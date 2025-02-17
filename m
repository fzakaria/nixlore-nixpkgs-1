From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] asusctl: 6.1.4 -> 6.1.7
Date: Mon, 17 Feb 2025 17:19:37 +0000
Message-ID: <382874.patch.0755546cae76@nixpkgs.nixlore.dev>
In-Reply-To: <382874@nixpkgs.nixlore.dev>
References: <382874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382874/commits/0755546cae76602c344a4b2f57717b07d8456f8c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asusctl/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index 86e8190dc46d..8df87263130f 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -14,20 +14,21 @@
   seatd,
   wayland,
   glibc,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "asusctl";
-  version = "6.1.4";
+  version = "6.1.7";
 
   src = fetchFromGitLab {
     owner = "asus-linux";
     repo = "asusctl";
     rev = version;
-    hash = "sha256-t5wjfazKadpYEc29LJmnh3Zdc53wQQY2DYpj3ijZ534=";
+    hash = "sha256-8VVnqHDZJYgnluqgBKfpuqVvdwpTwxZud8NtQCx2Q2E=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-1IwGjdx2BM6kA17mgYg5+pAr6UOiIuP6//05tcjmJBM=";
+  cargoHash = "sha256-H1KJjnpR0xH1wp4DPFBKEm8Za66sovsfcGluWkRADJI=";
 
   postPatch = ''
     files="
@@ -93,6 +94,8 @@ rustPlatform.buildRustPackage rec {
       --add-needed ${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Control daemon, CLI tools, and a collection of crates for interacting with ASUS ROG laptops";
     homepage = "https://gitlab.com/asus-linux/asusctl";
