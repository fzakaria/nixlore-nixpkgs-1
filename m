From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] mattermostLatest: init at 10.3.1
Date: Tue, 28 Jan 2025 17:04:40 +0000
Message-ID: <377592.patch.6410d3018ede@nixpkgs.nixlore.dev>
In-Reply-To: <377592@nixpkgs.nixlore.dev>
References: <377592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377592/commits/6410d3018eded03b9e3e86c5a6f31469e570e80e
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6572a7a52a95be7094e3beb8fae311272a53e99a)
---
 pkgs/by-name/ma/mattermost/package.nix       | 41 +++++++++++++-------
 pkgs/by-name/ma/mattermostLatest/package.nix | 20 ++++++++++
 2 files changed, 48 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/ma/mattermostLatest/package.nix

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index a32d7fa5660f..a59f1f894ae1 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -8,21 +8,31 @@
   fetchNpmDeps,
   jq,
   nixosTests,
+
+  versionInfo ? {
+    # ESR releases only.
+    # See https://docs.mattermost.com/upgrade/extended-support-release.html
+    # When a new ESR version is available (e.g. 8.1.x -> 9.5.x), update
+    # the version regex here as well.
+    #
+    # Ensure you also check ../mattermostLatest/package.nix.
+    regex = "^v(9\.11\.[0-9]+)$";
+    version = "9.11.6";
+    srcHash = "sha256-G9RYktnnVXdhNWp8q+bNbdlHB9ZOGtnESnZVOA7lDvE=";
+    vendorHash = "sha256-Gwv6clnq7ihoFC8ox8iEM5xp/us9jWUrcmqA9/XbxBE=";
+    npmDepsHash = "sha256-ysz38ywGxJ5DXrrcDmcmezKbc5Y7aug9jOWUzHRAs/0=";
+  },
 }:
 
 buildGoModule rec {
   pname = "mattermost";
-  # ESR releases only.
-  # See https://docs.mattermost.com/upgrade/extended-support-release.html
-  # When a new ESR version is available (e.g. 8.1.x -> 9.5.x), update
-  # the version regex in passthru.updateScript as well.
-  version = "9.11.6";
+  inherit (versionInfo) version;
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "mattermost";
-    rev = "v${version}";
-    hash = "sha256-G9RYktnnVXdhNWp8q+bNbdlHB9ZOGtnESnZVOA7lDvE=";
+    tag = "v${version}";
+    hash = versionInfo.srcHash;
     postFetch = ''
       cd $out/webapp
 
@@ -54,7 +64,7 @@ buildGoModule rec {
   npmDeps = fetchNpmDeps {
     inherit src;
     sourceRoot = "${src.name}/webapp";
-    hash = "sha256-ysz38ywGxJ5DXrrcDmcmezKbc5Y7aug9jOWUzHRAs/0=";
+    hash = versionInfo.npmDepsHash;
     makeCacheWritable = true;
     forceGitDeps = true;
   };
@@ -99,7 +109,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-Gwv6clnq7ihoFC8ox8iEM5xp/us9jWUrcmqA9/XbxBE=";
+  inherit (versionInfo) vendorHash;
 
   modRoot = "./server";
   preBuild = ''
@@ -142,10 +152,15 @@ buildGoModule rec {
 
   passthru = {
     updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^v(9\\.11\\.[0-9]+)$"
-      ];
+      extraArgs =
+        [
+          "--version-regex"
+          versionInfo.regex
+        ]
+        ++ lib.optionals (versionInfo.autoUpdate or null != null) [
+          "--override-filename"
+          versionInfo.autoUpdate
+        ];
     };
     tests.mattermost = nixosTests.mattermost;
   };
diff --git a/pkgs/by-name/ma/mattermostLatest/package.nix b/pkgs/by-name/ma/mattermostLatest/package.nix
new file mode 100644
index 000000000000..eb6b38ec1411
--- /dev/null
+++ b/pkgs/by-name/ma/mattermostLatest/package.nix
@@ -0,0 +1,20 @@
+{
+  mattermost,
+}:
+
+mattermost.override {
+  versionInfo = {
+    # Latest, non-RC releases only.
+    # If the latest is an ESR (Extended Support Release),
+    # duplicate it here to facilitate the update script.
+    # See https://docs.mattermost.com/about/mattermost-server-releases.html
+    # and make sure the version regex is up to date here.
+    # Ensure you also check ../mattermost/package.nix for ESR releases.
+    regex = "^v(10\.3\.[0-9]+)$";
+    version = "10.3.1";
+    srcHash = "sha256-nghwf9FgdqEDLkm8dKqhvY1SvALSZ8dasTDwMwbL5AI=";
+    vendorHash = "sha256-G2IhU8/XSITjJKNu1Iwwoabm+hG9r3kLPtZnlzuKBD8=";
+    npmDepsHash = "sha256-Dc+ZFQzRQoUnsZDnPs55gr6O82WwyuBEmCZYFAwW50M=";
+    autoUpdate = ./package.nix;
+  };
+}
