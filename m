From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dprint: add passthru.tests.version
Date: Sun, 10 Nov 2024 12:05:37 +0000
Message-ID: <354977.patch.d76335d63430@nixpkgs.nixlore.dev>
In-Reply-To: <354977@nixpkgs.nixlore.dev>
References: <354977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354977/commits/d76335d6343069e3455beb747055ac392c5bca0f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dprint/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/tools/dprint/default.nix b/pkgs/development/tools/dprint/default.nix
index f57edba6aa79..6e66d51dbe79 100644
--- a/pkgs/development/tools/dprint/default.nix
+++ b/pkgs/development/tools/dprint/default.nix
@@ -5,6 +5,8 @@
   rustPlatform,
   CoreFoundation,
   Security,
+  testers,
+  dprint,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,6 +29,17 @@ rustPlatform.buildRustPackage rec {
   # every commit upstream on GitHub Actions
   doCheck = false;
 
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit version;
+
+      package = dprint;
+      command = ''
+        DPRINT_CACHE_DIR="$(mktemp --directory)" dprint --version
+      '';
+    };
+  };
+
   meta = with lib; {
     description = "Code formatting platform written in Rust";
     longDescription = ''
