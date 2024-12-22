From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-gsl: don't use -Werror for clang
Date: Sun, 22 Dec 2024 07:08:04 +0000
Message-ID: <367310.patch.e91492a3e4d4@nixpkgs.nixlore.dev>
In-Reply-To: <367310@nixpkgs.nixlore.dev>
References: <367310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367310/commits/e91492a3e4d445e59aa1b7e2f4dd4bfef9811b9f
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

too many warnings
---
 pkgs/by-name/mi/microsoft-gsl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix
index 180560568511..1ababa6047a5 100644
--- a/pkgs/by-name/mi/microsoft-gsl/package.nix
+++ b/pkgs/by-name/mi/microsoft-gsl/package.nix
@@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [ gtest ];
 
-  # error: unsafe buffer access
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unsafe-buffer-usage";
+  # negate the `-Werror` flag as Microsoft doesn't build with clang
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error";
 
   patches = [
     # nvcc doesn't recognize the "gsl" attribute namespace (microsoft/onnxruntime#13573)
