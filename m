From: "imrying" <philiprying@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] remove with stdenv
Date: Sun, 29 Oct 2023 10:31:50 +0000
Message-ID: <264148.patch.89af7a0cdb36@nixpkgs.nixlore.dev>
In-Reply-To: <264148@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148/commits/89af7a0cdb368e6361568256b72d989fe505b076
X-GitHub-Login: imrying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/dlang-dfmt/mkDub.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
index 7348454aa387..60e2e35c8674 100644
--- a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
+++ b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
@@ -2,7 +2,6 @@
 , dtools ? pkgs.dtools or pkgs.rdmd, dmd ? pkgs.dmd, dcompiler ? dmd
 , dub ? pkgs.dub }:
 
-with stdenv;
 let
   # Filter function to remove the .dub package folder from src
   filterDub = name: type:
@@ -17,7 +16,7 @@ let
 
   # Fetch a dependency (source only for now)
   fromDub = dubDep:
-    mkDerivation rec {
+    stdenv.mkDerivation rec {
       name = "${src.name}-${version}";
       version = rev-to-version dubDep.fetch.rev;
       nativeBuildInputs = [ dcompiler dtools dub ];
