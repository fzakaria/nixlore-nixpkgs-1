From: "Giulio De Pasquale" <git@depasquale.giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ollama: set client version
Date: Wed, 24 Jan 2024 12:12:25 +0000
Message-ID: <283496.patch.1f06a093b4fa@nixpkgs.nixlore.dev>
In-Reply-To: <283496@nixpkgs.nixlore.dev>
References: <283496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283496/commits/1f06a093b4fafb1b64349dadf2fd1c9541d768cb
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ollama/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index 72c433daa9f9..1e92aeae1862 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -5,7 +5,7 @@
 , llama-cpp
 , makeWrapper
 , cudaSupport ? config.cudaSupport
-# TODO: missing ROCm support
+  # TODO: missing ROCm support
 }:
 
 let
@@ -38,8 +38,10 @@ buildGoModule rec {
     mkdir -p llama.cpp/build/linux/$buildType/$arch
 
     cp -r ${llama-cppNonStatic}/lib llama.cpp/build/linux/$buildType/$arch
-
+    
     popd
+
+    substituteInPlace version/version.go --replace "0.0.0" "${version}"
   '';
 
   buildPhase = ''
