From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: 5.0.1 -> 5.2.0
Date: Sat, 21 Jun 2025 17:00:48 +0000
Message-ID: <418798.patch.c48b594afc30@nixpkgs.nixlore.dev>
In-Reply-To: <418798@nixpkgs.nixlore.dev>
References: <418798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418798/commits/c48b594afc3079d26a1393494c68c01c82c73180
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 03e4a14efc04..bfd11d3ae64e 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -80,12 +80,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.0.1";
+  version = "5.2.0";
   pname = "darktable";
 
   src = fetchurl {
     url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    hash = "sha256-SpGNCU67qYPvZ6EMxxXD1+jKc4AJkgqf9l0zQXtt2YQ=";
+    hash = "sha256-U6Rs1G73EYSFxKv0q0B8GBY5u4Y0JD7A7R98HoKZvsY=";
   };
 
   nativeBuildInputs = [
@@ -193,6 +193,10 @@ stdenv.mkDerivation rec {
       )
     '';
 
+  postPatch = ''
+    patchShebangs ./tools/generate_styles_string.sh
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
