From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zincsearch: move to by-name
Date: Sat, 26 Oct 2024 08:23:39 +0000
Message-ID: <351371.patch.158b42e37f7b@nixpkgs.nixlore.dev>
In-Reply-To: <351371@nixpkgs.nixlore.dev>
References: <351371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351371/commits/158b42e37f7b3764de45757bf8279d95285b7a9c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/zi/zincsearch/package.nix     | 60 ++++++++++++++++++++++
 pkgs/servers/search/zincsearch/default.nix | 60 ----------------------
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 60 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/zi/zincsearch/package.nix
 delete mode 100644 pkgs/servers/search/zincsearch/default.nix

diff --git a/pkgs/by-name/zi/zincsearch/package.nix b/pkgs/by-name/zi/zincsearch/package.nix
new file mode 100644
index 000000000000..8a4c4928bdad
--- /dev/null
+++ b/pkgs/by-name/zi/zincsearch/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGo122Module,
+  fetchFromGitHub,
+  buildNpmPackage,
+}:
+
+let
+  version = "0.4.10-unstable-2024-10-25";
+  src = fetchFromGitHub {
+    owner = "zinclabs";
+    repo = "zincsearch";
+    rev = "0652db6d39badc753f28ee1122dcbc0e5da1c35e";
+    hash = "sha256-Py4fiZJ2fMwPe2afd19brR+62PGVoU67nMDMPlUFhKQ=";
+  };
+
+  webui = buildNpmPackage {
+    inherit src version;
+    pname = "zinc-ui";
+
+    sourceRoot = "${src.name}/web";
+
+    npmDepsHash = "sha256-2AjUaEOn2Tj+X4f42SvNq1kX07WxkB1sl5KtGdCjbdw=";
+
+    env = {
+      CYPRESS_INSTALL_BINARY = 0; # cypress tries to download binaries otherwise
+    };
+
+    installPhase = ''
+      mkdir -p $out/share
+      mv dist $out/share/zinc-ui
+    '';
+  };
+in
+
+buildGo122Module rec {
+  pname = "zincsearch";
+  inherit src version;
+
+  preBuild = ''
+    cp -r ${webui}/share/zinc-ui web/dist
+  '';
+
+  vendorHash = "sha256-JB6+sfMB7PgpPg1lmN9/0JFRLi1c7VBUMD/d4XmLIPw=";
+  subPackages = [ "cmd/zincsearch" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/zinclabs/zincsearch/pkg/meta.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Lightweight alternative to elasticsearch that requires minimal resources, written in Go";
+    mainProgram = "zincsearch";
+    homepage = "https://zincsearch-docs.zinc.dev/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/servers/search/zincsearch/default.nix b/pkgs/servers/search/zincsearch/default.nix
deleted file mode 100644
index 47edab16b15f..000000000000
--- a/pkgs/servers/search/zincsearch/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  buildNpmPackage,
-}:
-
-let
-  version = "0.4.10-unstable-2024-10-25";
-  src = fetchFromGitHub {
-    owner = "zinclabs";
-    repo = "zincsearch";
-    rev = "0652db6d39badc753f28ee1122dcbc0e5da1c35e";
-    hash = "sha256-Py4fiZJ2fMwPe2afd19brR+62PGVoU67nMDMPlUFhKQ=";
-  };
-
-  webui = buildNpmPackage {
-    inherit src version;
-    pname = "zinc-ui";
-
-    sourceRoot = "${src.name}/web";
-
-    npmDepsHash = "sha256-2AjUaEOn2Tj+X4f42SvNq1kX07WxkB1sl5KtGdCjbdw=";
-
-    env = {
-      CYPRESS_INSTALL_BINARY = 0; # cypress tries to download binaries otherwise
-    };
-
-    installPhase = ''
-      mkdir -p $out/share
-      mv dist $out/share/zinc-ui
-    '';
-  };
-in
-
-buildGoModule rec {
-  pname = "zincsearch";
-  inherit src version;
-
-  preBuild = ''
-    cp -r ${webui}/share/zinc-ui web/dist
-  '';
-
-  vendorHash = "sha256-JB6+sfMB7PgpPg1lmN9/0JFRLi1c7VBUMD/d4XmLIPw=";
-  subPackages = [ "cmd/zincsearch" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/zinclabs/zincsearch/pkg/meta.Version=${version}"
-  ];
-
-  meta = with lib; {
-    description = "Lightweight alternative to elasticsearch that requires minimal resources, written in Go";
-    mainProgram = "zincsearch";
-    homepage = "https://zincsearch-docs.zinc.dev/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dit7ya ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b71bc9b6453..95a20ee28383 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14062,10 +14062,6 @@ with pkgs;
 
   zip = callPackage ../tools/archivers/zip { };
 
-  zincsearch = callPackage ../servers/search/zincsearch {
-    buildGoModule = buildGo122Module;
-  };
-
   zkfuse = callPackage ../tools/filesystems/zkfuse { };
 
   zpaq = callPackage ../tools/archivers/zpaq { };
