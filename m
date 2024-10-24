From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] send: init at 3.4.23
Date: Thu, 24 Oct 2024 12:16:02 +0000
Message-ID: <350931.patch.995db3f29a6e@nixpkgs.nixlore.dev>
In-Reply-To: <350931@nixpkgs.nixlore.dev>
References: <350931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350931/commits/995db3f29a6e2c2c129a6a581437cf3f17334778
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/send/package.nix | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/se/send/package.nix

diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
new file mode 100644
index 000000000000..4c92e5642f62
--- /dev/null
+++ b/pkgs/by-name/se/send/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  nixosTests,
+}:
+
+buildNpmPackage rec {
+  pname = "send";
+  version = "3.4.23";
+
+  src = fetchFromGitHub {
+    owner = "timvisee";
+    repo = "send";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bqQEXLwUvTKX+m2yNHRnrl+eeaGmcovXpXugxd+j14A=";
+  };
+
+  npmDepsHash = "sha256-r1iaurKuhpP0sevB5pFdtv9j1ikM1fKL7Jgakh4FzTI=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  env = {
+    PUPPETEER_SKIP_CHROMIUM_DOWNLOAD = "true";
+  };
+
+  makeCacheWritable = true;
+
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  NODE_OPTIONS = "--openssl-legacy-provider";
+
+  postInstall = ''
+    cp -r dist $out/lib/node_modules/send/
+    ln -s $out/lib/node_modules/send/dist/version.json $out/lib/node_modules/send/version.json
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/send \
+      --add-flags $out/lib/node_modules/send/server/bin/prod.js \
+      --set "NODE_ENV" "production"
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) send;
+  };
+
+  meta = {
+    description = "File Sharing Experiment";
+    changelog = "https://github.com/timvisee/send/releases/tag/v${version}";
+    homepage = "https://github.com/timvisee/send";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "send";
+  };
+}
