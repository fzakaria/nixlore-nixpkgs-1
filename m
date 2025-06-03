From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softhsm: fix and enable strictDeps
Date: Tue, 03 Jun 2025 13:42:02 +0000
Message-ID: <413602.patch.916d98f71ff3@nixpkgs.nixlore.dev>
In-Reply-To: <413602@nixpkgs.nixlore.dev>
References: <413602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413602/commits/916d98f71ff31cb95428a280a81bf37e7af55982
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softhsm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index 48d64a0935d2..19be262667a4 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
     "--with-objectstore-backend-db"
     "--sysconfdir=$out/etc"
     "--localstatedir=$out/var"
+    # The configure script checks for the sqlite3 command, but never uses it.
+    # Provide an arbitrary executable file for cross scenarios.
+    "ac_cv_path_SQLITE3=/"
   ];
 
   buildInputs = [
@@ -29,6 +32,8 @@ stdenv.mkDerivation rec {
     sqlite
   ];
 
+  strictDeps = true;
+
   postInstall = "rm -rf $out/var";
 
   meta = with lib; {
