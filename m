From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] pamtester: add autoreconfHook
Date: Sat, 28 Dec 2024 17:04:22 +0000
Message-ID: <368864.patch.37ec46ac40ac@nixpkgs.nixlore.dev>
In-Reply-To: <368864@nixpkgs.nixlore.dev>
References: <368864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368864/commits/37ec46ac40ac9016921d69fb3673473fd7a20c95
X-GitHub-Login: IliyanKostov9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build with GCC 14.
---
 pkgs/by-name/pa/pamtester/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pamtester/package.nix b/pkgs/by-name/pa/pamtester/package.nix
index aa8eba4c6f5c..42a716524925 100644
--- a/pkgs/by-name/pa/pamtester/package.nix
+++ b/pkgs/by-name/pa/pamtester/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  autoreconfHook,
   fetchurl,
   pam,
 }:
@@ -14,6 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "1mdj1wj0adcnx354fs17928yn2xfr1hj5mfraq282dagi873sqw3";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs = [ pam ];
 
   meta = with lib; {
