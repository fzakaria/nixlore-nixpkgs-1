From: "Kris Budde" <kris@budd.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] move myks to pkgs/by-name
Date: Sat, 11 May 2024 08:49:49 +0000
Message-ID: <310785.patch.aa0026163f87@nixpkgs.nixlore.dev>
In-Reply-To: <310785@nixpkgs.nixlore.dev>
References: <310785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310785/commits/aa0026163f87d37fd36a081094657dbd32a3fce8
X-GitHub-Login: kbudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myks/package.nix        | 51 +++++++++++++++++++++++++
 pkgs/development/tools/myks/default.nix | 51 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/my/myks/package.nix
 delete mode 100644 pkgs/development/tools/myks/default.nix

diff --git a/pkgs/by-name/my/myks/package.nix b/pkgs/by-name/my/myks/package.nix
new file mode 100644
index 000000000000..de097e907dc8
--- /dev/null
+++ b/pkgs/by-name/my/myks/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "myks";
+  version = "3.4.4";
+
+  src = fetchFromGitHub {
+    owner = "mykso";
+    repo = "myks";
+    rev = "v${version}";
+    hash = "sha256-PaA8j4BWijhPR3DTZ0nnO54v0Uj/DpFdJpofseTA1+A=";
+  };
+
+  vendorHash = "sha256-A30SyqgAeYwgiYLZF9M3iW2u8JXPU6ozUThziCmSRgU=";
+
+  subPackages = ".";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=nixpkg-${src.rev}"
+    "-X main.date=1970-01-01"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  CGO_ENABLED = 0;
+
+  postInstall = ''
+    installShellCompletion --cmd myks \
+      --bash <($out/bin/myks completion bash) \
+      --zsh <($out/bin/myks completion zsh) \
+      --fish <($out/bin/myks completion fish)
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/mykso/myks/blob/main/CHANGELOG.md";
+    description = "A configuration framework for Kubernetes applications";
+    license = licenses.mit;
+    homepage = "https://github.com/mykso/myks";
+    maintainers = [ maintainers.kbudde ];
+    mainProgram = "myks";
+  };
+}
diff --git a/pkgs/development/tools/myks/default.nix b/pkgs/development/tools/myks/default.nix
deleted file mode 100644
index de097e907dc8..000000000000
--- a/pkgs/development/tools/myks/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  testers,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "myks";
-  version = "3.4.4";
-
-  src = fetchFromGitHub {
-    owner = "mykso";
-    repo = "myks";
-    rev = "v${version}";
-    hash = "sha256-PaA8j4BWijhPR3DTZ0nnO54v0Uj/DpFdJpofseTA1+A=";
-  };
-
-  vendorHash = "sha256-A30SyqgAeYwgiYLZF9M3iW2u8JXPU6ozUThziCmSRgU=";
-
-  subPackages = ".";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-    "-X main.commit=nixpkg-${src.rev}"
-    "-X main.date=1970-01-01"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  CGO_ENABLED = 0;
-
-  postInstall = ''
-    installShellCompletion --cmd myks \
-      --bash <($out/bin/myks completion bash) \
-      --zsh <($out/bin/myks completion zsh) \
-      --fish <($out/bin/myks completion fish)
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/mykso/myks/blob/main/CHANGELOG.md";
-    description = "A configuration framework for Kubernetes applications";
-    license = licenses.mit;
-    homepage = "https://github.com/mykso/myks";
-    maintainers = [ maintainers.kbudde ];
-    mainProgram = "myks";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 882237348c52..bbdbad05f58c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19193,8 +19193,6 @@ with pkgs;
 
   msitools = callPackage ../development/tools/misc/msitools { };
 
-  myks = callPackage ../development/tools/myks { };
-
   haskell-ci = haskell.lib.compose.justStaticExecutables haskellPackages.haskell-ci;
 
   nailgun = callPackage ../development/tools/nailgun { };
