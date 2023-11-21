From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: Fix `otool` and `install_name_tool` paths not set in settings
Date: Tue, 21 Nov 2023 13:20:37 +0000
Message-ID: <268960.patch.cc47203a9498@nixpkgs.nixlore.dev>
In-Reply-To: <268960@nixpkgs.nixlore.dev>
References: <268960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268960/commits/cc47203a94982b25b8428b8c814ae88a698a4c4c
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #267250
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 83b986be2b32..4429ab41dca5 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -477,6 +477,11 @@ stdenv.mkDerivation ({
   preInstall = ''
     pushd _build/bindist/*
 
+    # the bindist configure script uses different env variables than the GHC configure script
+    # see https://github.com/NixOS/nixpkgs/issues/267250 and https://gitlab.haskell.org/ghc/ghc/-/issues/24211
+    export InstallNameToolCmd=$INSTALL_NAME_TOOL
+    export OtoolCmd=$OTOOL
+
     $configureScript $configureFlags "''${configureFlagsArray[@]}"
   '';
 
