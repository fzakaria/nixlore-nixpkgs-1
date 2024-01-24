From: "Giulio De Pasquale" <git@depasquale.giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ollama: wrap ollama with libnvidia path / add NVIDIA support
Date: Wed, 24 Jan 2024 12:12:23 +0000
Message-ID: <283496.patch.db6416541acf@nixpkgs.nixlore.dev>
In-Reply-To: <283496@nixpkgs.nixlore.dev>
References: <283496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283496/commits/db6416541acf065f584ae5e15a41c987eee998b1
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ollama/default.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index b881809ee1d9..72c433daa9f9 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -1,7 +1,11 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, config
 , llama-cpp
+, makeWrapper
+, cudaSupport ? config.cudaSupport
+# TODO: missing ROCm support
 }:
 
 let
@@ -16,20 +20,17 @@ buildGoModule rec {
     repo = "ollama";
     rev = "v${version}";
     hash = "sha256-0hwzIJV3RiQrhAqoHzWYV2/bSXHae2JhbJ5wqEmc4VM=";
-    fetchSubmodules = true;
   };
 
-  preConfigure = ''
-    export CGO_CFLAGS="-g"
-  '';
 
   preBuild = ''
     go mod vendor
     go generate ./...
   '';
 
+  # TODO: missing darwin support
   postPatch = ''
-    local arch="x86_64"
+    local arch="foo"
     local buildType="release"
 
     pushd llm
@@ -49,8 +50,11 @@ buildGoModule rec {
     mkdir -p $out/bin
 
     cp ollama $out/bin
+
+  '' + lib.optionalString cudaSupport ''
+    wrapProgram $out/bin/ollama --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"
   '';
-  
+
   vendorHash = "sha256-wXRbfnkbeXPTOalm7SFLvHQ9j46S/yLNbFy+OWNSamQ=";
 
   ldflags = [
@@ -60,6 +64,10 @@ buildGoModule rec {
     "-X=github.com/jmorganca/ollama/server.mode=release"
   ];
 
+  nativeBuildInputs = lib.optionals cudaSupport [
+    makeWrapper
+  ];
+
   meta = with lib; {
     description = "Get up and running with large language models locally";
     homepage = "https://github.com/jmorganca/ollama";
