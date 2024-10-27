From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] intel-vaapi-driver: 2.4.1 -> 2.4.1-unstable-2024-10-27
Date: Sun, 27 Oct 2024 13:33:09 +0000
Message-ID: <351663.patch.410f5d583eb8@nixpkgs.nixlore.dev>
In-Reply-To: <351663@nixpkgs.nixlore.dev>
References: <351663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351663/commits/410f5d583eb826f98a295f4df9806cf7a5f18eb2
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix hwdec with libva 2.22, see https://github.com/intel/intel-vaapi-driver/pull/566

It seems upstream will [no longer create new releases][1], use unstable
version for now.

[1]: https://github.com/intel/intel-vaapi-driver/pull/569
---
 pkgs/by-name/in/intel-vaapi-driver/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix
index 19135ed2692e..21a7f06f5f45 100644
--- a/pkgs/by-name/in/intel-vaapi-driver/package.nix
+++ b/pkgs/by-name/in/intel-vaapi-driver/package.nix
@@ -19,15 +19,15 @@
   enableGui ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "intel-vaapi-driver";
-  version = "2.4.1";
+  version = "2.4.1-unstable-2024-10-27";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-vaapi-driver";
-    rev = version;
-    sha256 = "1cidki3av9wnkgwi7fklxbg3bh6kysf8w3fk2qadjr05a92mx3zp";
+    rev = "d30e01329344858f3c84d0ef9c2b68cbde37bb9a";
+    hash = "sha256-hMXFLXXTe2qvdk8svVlJ0sWJUIv8lu5DXk53SlBO0Cg=";
   };
 
   # Set the correct install path:
