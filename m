From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] miniz: add `updateScript`
Date: Sun, 28 Apr 2024 02:22:52 +0000
Message-ID: <307371.patch.cbf2537a12b7@nixpkgs.nixlore.dev>
In-Reply-To: <307371@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371/commits/cbf2537a12b7eb2806792fe379dff13f764a87a5
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/miniz/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
index 7583ad9f0f9e..d67fab346f17 100644
--- a/pkgs/development/libraries/miniz/default.nix
+++ b/pkgs/development/libraries/miniz/default.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib
+, fetchFromGitHub
+, nix-update-script
+, stdenv
+, cmake
+}:
 
 stdenv.mkDerivation rec {
   pname = "miniz";
@@ -10,6 +15,7 @@ stdenv.mkDerivation rec {
     rev = version;
     hash = "sha256-3J0bkr2Yk+MJXilUqOCHsWzuykySv5B1nepmucvA4hg=";
   };
+  passthru.updateScript = nix-update-script {};
 
   nativeBuildInputs = [ cmake ];
 
