From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mangal: move to by-name
Date: Thu, 18 Jul 2024 23:10:12 +0000
Message-ID: <328284.patch.4bcfdfd27158@nixpkgs.nixlore.dev>
In-Reply-To: <328284@nixpkgs.nixlore.dev>
References: <328284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328284/commits/4bcfdfd271587d2ada5e17fe967035bda1254085
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mangal/default.nix | 40 -----------------------
 pkgs/by-name/ma/mangal/package.nix        | 40 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/misc/mangal/default.nix
 create mode 100644 pkgs/by-name/ma/mangal/package.nix

diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
deleted file mode 100644
index cc485d84e8e0..000000000000
--- a/pkgs/applications/misc/mangal/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
-
-buildGoModule rec {
-  pname = "mangal";
-  version = "4.0.6";
-
-  src = fetchFromGitHub {
-    owner = "metafates";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-nbJdePlzZFM2ihbvFIMKyYZ9C0uKjU3TE5VLduLvtKE=";
-  };
-
-  proxyVendor = true;
-  vendorHash = null;
-
-  ldflags = [ "-s" "-w" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-    # Mangal creates a config file in the folder ~/.config/mangal and fails if not possible
-    export MANGAL_CONFIG_PATH=`mktemp -d`
-    installShellCompletion --cmd mangal \
-      --bash <($out/bin/mangal completion bash) \
-      --zsh <($out/bin/mangal completion zsh) \
-      --fish <($out/bin/mangal completion fish)
-  '';
-
-  doCheck = false; # test fail because of sandbox
-
-  meta = with lib; {
-    description =
-      "A fancy CLI app written in Go which scrapes, downloads and packs manga into different formats";
-    homepage = "https://github.com/metafates/mangal";
-    license = licenses.mit;
-    maintainers = [ maintainers.bertof ];
-    mainProgram = "mangal";
-  };
-}
diff --git a/pkgs/by-name/ma/mangal/package.nix b/pkgs/by-name/ma/mangal/package.nix
new file mode 100644
index 000000000000..cc485d84e8e0
--- /dev/null
+++ b/pkgs/by-name/ma/mangal/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "mangal";
+  version = "4.0.6";
+
+  src = fetchFromGitHub {
+    owner = "metafates";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-nbJdePlzZFM2ihbvFIMKyYZ9C0uKjU3TE5VLduLvtKE=";
+  };
+
+  proxyVendor = true;
+  vendorHash = null;
+
+  ldflags = [ "-s" "-w" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    # Mangal creates a config file in the folder ~/.config/mangal and fails if not possible
+    export MANGAL_CONFIG_PATH=`mktemp -d`
+    installShellCompletion --cmd mangal \
+      --bash <($out/bin/mangal completion bash) \
+      --zsh <($out/bin/mangal completion zsh) \
+      --fish <($out/bin/mangal completion fish)
+  '';
+
+  doCheck = false; # test fail because of sandbox
+
+  meta = with lib; {
+    description =
+      "A fancy CLI app written in Go which scrapes, downloads and packs manga into different formats";
+    homepage = "https://github.com/metafates/mangal";
+    license = licenses.mit;
+    maintainers = [ maintainers.bertof ];
+    mainProgram = "mangal";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2018bdc1ec2..77bbede50cef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1001,8 +1001,6 @@ with pkgs;
 
   graph-easy = callPackage ../tools/graphics/graph-easy { };
 
-  mangal = callPackage ../applications/misc/mangal { };
-
   mermaid-filter = callPackage ../tools/misc/mermaid-filter { };
 
   graphw00f = callPackage ../tools/security/graphw00f { };
