From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meteor: fix error detecting glibc/musl
Date: Thu, 21 Nov 2024 12:33:06 +0000
Message-ID: <357883.patch.e622c49226c4@nixpkgs.nixlore.dev>
In-Reply-To: <357883@nixpkgs.nixlore.dev>
References: <357883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357883/commits/e622c49226c488dc2c09a973a991a154bc6fd694
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meteor/fibers-glibc.patch | 13 +++++++++++++
 pkgs/by-name/me/meteor/package.nix        |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/me/meteor/fibers-glibc.patch

diff --git a/pkgs/by-name/me/meteor/fibers-glibc.patch b/pkgs/by-name/me/meteor/fibers-glibc.patch
new file mode 100644
index 000000000000..c2e2bded2f49
--- /dev/null
+++ b/pkgs/by-name/me/meteor/fibers-glibc.patch
@@ -0,0 +1,13 @@
+diff --git a/packages/meteor-tool/.2.7.3.1mjjp3y.wu0o++os.linux.x86_64+web.browser+web.browser.legacy+web.cordova/mt-os.linux.x86_64/dev_bundle/lib/node_modules/fibers/fibers.js b/packages/meteor-tool/.2.7.3.1mjjp3y.wu0o++os.linux.x86_64+web.browser+web.browser.legacy+web.cordova/mt-os.linux.x86_64/dev_bundle/lib/node_modules/fibers/fibers.js
+index 96928630..25b6d82b 100644
+--- a/packages/meteor-tool/.2.7.3.1mjjp3y.wu0o++os.linux.x86_64+web.browser+web.browser.legacy+web.cordova/mt-os.linux.x86_64/dev_bundle/lib/node_modules/fibers/fibers.js
++++ b/packages/meteor-tool/.2.7.3.1mjjp3y.wu0o++os.linux.x86_64+web.browser+web.browser.legacy+web.cordova/mt-os.linux.x86_64/dev_bundle/lib/node_modules/fibers/fibers.js
+@@ -8,7 +8,7 @@ if (process.fiberLib) {
+ 
+ 	// Look for binary for this platform
+ 	var modPath = path.join(__dirname, 'bin', process.platform+ '-'+ process.arch+ '-'+ process.versions.modules+
+-		((process.platform === 'linux') ? '-'+ detectLibc.family : ''), 'fibers');
++		((process.platform === 'linux') ? '-'+ (detectLibc.family || 'glibc') : ''), 'fibers');
+ 	try {
+ 		// Pull in fibers implementation
+ 		process.fiberLib = module.exports = require(modPath).Fiber;
diff --git a/pkgs/by-name/me/meteor/package.nix b/pkgs/by-name/me/meteor/package.nix
index 31491c8b5846..da8e20a34d96 100644
--- a/pkgs/by-name/me/meteor/package.nix
+++ b/pkgs/by-name/me/meteor/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation {
     # necessary.
     pushd $out
     patch -p1 < ${./main.patch}
+    patch -p1 < ${./fibers-glibc.patch}
     popd
     substituteInPlace $out/tools/cli/main.js \
       --replace "@INTERPRETER@" "$(cat $NIX_CC/nix-support/dynamic-linker)" \
