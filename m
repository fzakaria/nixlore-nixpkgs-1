From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/39] move DarwinTools to `nativeBuildInputs`
Date: Fri, 07 Jun 2024 04:07:10 +0000
Message-ID: <317900.patch.2758f9b69c8d@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/2758f9b69c8d0a841c977bd9ed84a73a6b325b98
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index dac41b7017e5..1d21210b8016 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -42,13 +42,12 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin [
     unzip
     curl
+    darwin.DarwinTools
+    xcbuild
   ];
 
   buildInputs = [
     libxml2
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.DarwinTools
-    xcbuild
   ];
 
   dontUseCmakeConfigure = true;
