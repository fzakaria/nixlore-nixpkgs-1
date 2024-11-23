From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lager: fix build on darwin
Date: Sat, 23 Nov 2024 14:26:00 +0000
Message-ID: <358449.patch.c1ce84f7bac0@nixpkgs.nixlore.dev>
In-Reply-To: <358449@nixpkgs.nixlore.dev>
References: <358449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358449/commits/c1ce84f7bac06df68fd05e5e23d8f40c9af02217
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bazel configuration file `BUILD` conflicts with the build folder
that should be created. Its fine to just remove it since we are not
using bazel to build this package.

(cherry picked from commit 708ef463a8a9dd0b338be9d86187362767f1b566)
---
 pkgs/by-name/la/lager/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
index 83144cca3bdf..d463a8bc1804 100644
--- a/pkgs/by-name/la/lager/package.nix
+++ b/pkgs/by-name/la/lager/package.nix
@@ -29,7 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-Dlager_BUILD_EXAMPLES=OFF"
   ];
-
+  preConfigure = ''
+    rm BUILD
+  '';
   meta = {
     homepage = "https://github.com/arximboldi/lager";
     description = "C++ library for value-oriented design using the unidirectional data-flow architecture — Redux for C++";
