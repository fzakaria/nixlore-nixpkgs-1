From: "Tanel Dettenborn" <tanel@ssrc.tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] screen: 4.9.1 -> 5.0.0
Date: Fri, 16 May 2025 13:46:48 +0000
Message-ID: <407632.patch.7959cc9b56a7@nixpkgs.nixlore.dev>
In-Reply-To: <407632@nixpkgs.nixlore.dev>
References: <407632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407632/commits/7959cc9b56a7de62c15f1ab54d8065b256d6f478
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rational of swithing to version v5.0.0.
4.9.1 was broken cross-compilation with GCC 14.

Signed-off-by: Tanel Dettenborn <tanel@ssrc.tii.ae>
(cherry picked from commit 4fd304c580d3704b4f3a9955b354148b4f1d73b1)
---
 pkgs/tools/misc/screen/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index 45319b2b79a6..0ea61f0650fa 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "screen";
-  version = "4.9.1";
+  version = "5.0.0";
 
   src = fetchurl {
     url = "mirror://gnu/screen/screen-${version}.tar.gz";
-    hash = "sha256-Js7z48QlccDUhK1vrxEMXBUJH7+HKwb6eqR2bHQFrGk=";
+    hash = "sha256-8Eo50AoOXHyGpVM4gIkDCCrV301z3xov00JZdq7ZSXE=";
   };
 
   configureFlags = [
@@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
     "--enable-rxvt_osc"
   ];
 
+  # We need _GNU_SOURCE so that mallocmock_reset() is defined: https://savannah.gnu.org/bugs/?66416
+  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isGNU) "-D_GNU_SOURCE=1 -Wno-int-conversion -Wno-incompatible-pointer-types";
+
   nativeBuildInputs = [
     autoreconfHook
   ];
