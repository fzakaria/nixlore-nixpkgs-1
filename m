From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] distrho: 2021-03-15 -> 2021-03-15-unstable-2024-05-01, fix build
Date: Sat, 02 Nov 2024 16:26:33 +0000
Message-ID: <353163.patch.5be13c7eadfa@nixpkgs.nixlore.dev>
In-Reply-To: <353163@nixpkgs.nixlore.dev>
References: <353163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353163/commits/5be13c7eadfac346d2f78863db2d95c34d11ddf7
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/di/distrho-ports/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index 4ba3a9c9fb3d..dcee3bbadd74 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -20,14 +20,14 @@ let
     fftwFloat
   ];
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "distrho-ports";
-  version = "2021-03-15";
+  version = "2021-03-15-unstable-2024-05-01";
 
   src = fetchFromGitHub {
     owner = "DISTRHO";
     repo = "DISTRHO-Ports";
-    rev = version;
+    rev = "b3596e6a690eb0556e69e8b6d943fee2dfbb04fb";
     sha256 = "00fgqwayd20akww3n2imyqscmyrjyc9jj0ar13k9dhpaxqk2jxbf";
   };
 
@@ -47,6 +47,8 @@ stdenv.mkDerivation rec {
     libXrender
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
+
   postFixup = ''
     for file in \
       $out/lib/lv2/vitalium.lv2/vitalium.so \
