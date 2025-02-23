From: "vys" <hey@vyslix.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cxxopts: set C++ std to 17 to fix building with icu4c-76.1
Date: Sun, 23 Feb 2025 21:04:25 +0000
Message-ID: <384606.patch.1f3e2b40ec55@nixpkgs.nixlore.dev>
In-Reply-To: <384606@nixpkgs.nixlore.dev>
References: <384606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384606/commits/1f3e2b40ec55ecb72328439b3f32c9b312cd7607
X-GitHub-Login: wspyams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

format package.nix with nixfmt

https://github.com/NixOS/nixpkgs/actions/runs/13486882877/job/37679180838?pr=384606

cxxopts: fix possible argument overwrite

changed DCMAKE to DCXXOPTS to better align with the package and resolve
the review
---
 pkgs/by-name/cx/cxxopts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cx/cxxopts/package.nix b/pkgs/by-name/cx/cxxopts/package.nix
index 667a6450d1ed..6bc625839019 100644
--- a/pkgs/by-name/cx/cxxopts/package.nix
+++ b/pkgs/by-name/cx/cxxopts/package.nix
@@ -7,7 +7,6 @@
   pkg-config,
   enableUnicodeHelp ? true,
 }:
-
 stdenv.mkDerivation rec {
   pname = "cxxopts";
   version = "3.2.1";
@@ -22,6 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals enableUnicodeHelp [ icu74.dev ];
   cmakeFlags = [
     "-DCXXOPTS_BUILD_EXAMPLES=OFF"
+    "-DCXXOPTS_CXX_STANDARD=17"
   ] ++ lib.optional enableUnicodeHelp "-DCXXOPTS_USE_UNICODE_HELP=TRUE";
   nativeBuildInputs = [ cmake ] ++ lib.optionals enableUnicodeHelp [ pkg-config ];
 
