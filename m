From: "Kris Budde" <kris@budd.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] new package myks
Date: Sat, 11 May 2024 08:49:48 +0000
Message-ID: <310785.patch.6c0b38d80963@nixpkgs.nixlore.dev>
In-Reply-To: <310785@nixpkgs.nixlore.dev>
References: <310785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310785/commits/6c0b38d8096344e66cd699a61662eb9b9d333a30
X-GitHub-Login: kbudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/myks/default.nix | 51 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/tools/myks/default.nix

diff --git a/pkgs/development/tools/myks/default.nix b/pkgs/development/tools/myks/default.nix
new file mode 100644
index 000000000000..de097e907dc8
--- /dev/null
+++ b/pkgs/development/tools/myks/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbdbad05f58c..882237348c52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19193,6 +19193,8 @@ with pkgs;
 
   msitools = callPackage ../development/tools/misc/msitools { };
 
+  myks = callPackage ../development/tools/myks { };
+
   haskell-ci = haskell.lib.compose.justStaticExecutables haskellPackages.haskell-ci;
 
   nailgun = callPackage ../development/tools/nailgun { };
