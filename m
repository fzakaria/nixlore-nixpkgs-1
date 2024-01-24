From: "Giulio De Pasquale" <git@depasquale.giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ollama: test 0.1.17 -> 0.1.21. Work in progress, support only for linux
Date: Wed, 24 Jan 2024 12:12:22 +0000
Message-ID: <283496.patch.842cddf9ef07@nixpkgs.nixlore.dev>
In-Reply-To: <283496@nixpkgs.nixlore.dev>
References: <283496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283496/commits/842cddf9ef079546f5c1b8f48b7b948f003b0980
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ollama/default.nix | 47 +++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index 72c72c3afc72..b881809ee1d9 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -4,33 +4,54 @@
 , llama-cpp
 }:
 
+let
+  llama-cppNonStatic = (llama-cpp.override { static = false; });
+in
 buildGoModule rec {
   pname = "ollama";
-  version = "0.1.20";
+  version = "0.1.21";
 
   src = fetchFromGitHub {
     owner = "jmorganca";
     repo = "ollama";
     rev = "v${version}";
-    hash = "sha256-3rB/L0dNiRBlxUElfmcjbxtE9O7ErykEWwgIZscKWj0=";
+    hash = "sha256-0hwzIJV3RiQrhAqoHzWYV2/bSXHae2JhbJ5wqEmc4VM=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    # disable passing the deprecated gqa flag to llama-cpp-server
-    # see https://github.com/ggerganov/llama.cpp/issues/2975
-    ./disable-gqa.patch
+  preConfigure = ''
+    export CGO_CFLAGS="-g"
+  '';
 
-    # replace the call to the bundled llama-cpp-server with the one in the llama-cpp package
-    ./set-llamacpp-path.patch
-  ];
+  preBuild = ''
+    go mod vendor
+    go generate ./...
+  '';
 
   postPatch = ''
-    substituteInPlace llm/llama.go \
-      --subst-var-by llamaCppServer "${llama-cpp}/bin/llama-cpp-server"
-    substituteInPlace server/routes_test.go --replace "0.0.0" "${version}"
+    local arch="x86_64"
+    local buildType="release"
+
+    pushd llm
+
+    mkdir -p llama.cpp/build/linux/$buildType/$arch
+
+    cp -r ${llama-cppNonStatic}/lib llama.cpp/build/linux/$buildType/$arch
+
+    popd
+  '';
+
+  buildPhase = ''
+    go build .
   '';
 
-  vendorHash = "sha256-yGdCsTJtvdwHw21v0Ot6I8gxtccAvNzZyRu1T0vaius=";
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp ollama $out/bin
+  '';
+  
+  vendorHash = "sha256-wXRbfnkbeXPTOalm7SFLvHQ9j46S/yLNbFy+OWNSamQ=";
 
   ldflags = [
     "-s"
