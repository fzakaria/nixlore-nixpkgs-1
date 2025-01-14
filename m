From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsearpc: 3.3-20230626 -> 3.3-20241031
Date: Tue, 14 Jan 2025 17:36:11 +0000
Message-ID: <373788.patch.b9aa3f3439f4@nixpkgs.nixlore.dev>
In-Reply-To: <373788@nixpkgs.nixlore.dev>
References: <373788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373788/commits/b9aa3f3439f4ecc6b781b6f850bc92cb6c225461
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix build with GCC14

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit f4f34dc80d90d7f71135a985430dcf10719c6163)
---
 pkgs/by-name/li/libsearpc/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libsearpc/package.nix b/pkgs/by-name/li/libsearpc/package.nix
index a16fdb584de4..219c5221ca02 100644
--- a/pkgs/by-name/li/libsearpc/package.nix
+++ b/pkgs/by-name/li/libsearpc/package.nix
@@ -10,15 +10,15 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "3.3-20230626";
-  commit = "783141fb694f3bd1f8bd8a783670dd25a53b9fc1";
+  version = "3.3-20241031";
+  commit = "d00c062d76d86b76c8c179bfb4babc9e2200b3f1";
   pname = "libsearpc";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "libsearpc";
     rev = commit;
-    sha256 = "sha256-nYYp3EyA8nufhbWaw4Lv/c4utGYaxC+PoFyamUEVJx4=";
+    sha256 = "sha256-Ze1dOEFUIA16OlqkyDjQw6c6JcDECjYsdCm5um0kG/c=";
   };
 
   nativeBuildInputs = [
@@ -32,12 +32,12 @@ stdenv.mkDerivation rec {
     jansson
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/haiwen/libsearpc";
     description = "Simple and easy-to-use C language RPC framework based on GObject System";
     mainProgram = "searpc-codegen.py";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ greizgh ];
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ greizgh ];
   };
 }
