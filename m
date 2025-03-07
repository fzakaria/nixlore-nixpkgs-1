From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] go-graft, gg: merge duplicated package
Date: Fri, 07 Mar 2025 08:47:46 +0000
Message-ID: <387824.patch.56ef85ba0c5c@nixpkgs.nixlore.dev>
In-Reply-To: <387824@nixpkgs.nixlore.dev>
References: <387824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387824/commits/56ef85ba0c5caf58abbe6f94282d4943eabf18e9
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/gg/package.nix       | 43 ----------------------------
 pkgs/by-name/go/go-graft/package.nix | 31 ++++++++++++++++----
 2 files changed, 26 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/gg/gg/package.nix

diff --git a/pkgs/by-name/gg/gg/package.nix b/pkgs/by-name/gg/gg/package.nix
deleted file mode 100644
index f1a08af09d38..000000000000
--- a/pkgs/by-name/gg/gg/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-buildGoModule rec {
-  pname = "gg";
-  version = "0.2.19";
-
-  src = fetchFromGitHub {
-    owner = "mzz2017";
-    repo = "gg";
-    rev = "v${version}";
-    hash = "sha256-DXW0NtFYvcCX4CgMs5/5HPaO9f9eFtw401wmJdCbHPU=";
-  };
-
-  vendorHash = "sha256-fnM4ycqDyruCdCA1Cr4Ki48xeQiTG4l5dLVuAafEm14=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd gg \
-    --bash completion/bash/gg \
-    --fish completion/fish/gg.fish \
-    --zsh completion/zsh/_gg
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/mzz2017/gg";
-    changelog = "https://github.com/mzz2017/gg/releases/tag/${src.rev}";
-    description = "Command-line tool for one-click proxy in your research and development";
-    license = licenses.agpl3Only;
-    mainProgram = "gg";
-    maintainers = with maintainers; [ oluceps ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/go/go-graft/package.nix b/pkgs/by-name/go/go-graft/package.nix
index 29de38c5a38a..96bd24aa40a3 100644
--- a/pkgs/by-name/go/go-graft/package.nix
+++ b/pkgs/by-name/go/go-graft/package.nix
@@ -1,4 +1,9 @@
-{ lib, fetchFromGitHub, buildGoModule }:
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
 
 buildGoModule rec {
   pname = "go-graft";
@@ -8,20 +13,36 @@ buildGoModule rec {
     owner = "mzz2017";
     repo = "gg";
     rev = "v${version}";
-    sha256 = "sha256-DXW0NtFYvcCX4CgMs5/5HPaO9f9eFtw401wmJdCbHPU=";
+    hash = "sha256-DXW0NtFYvcCX4CgMs5/5HPaO9f9eFtw401wmJdCbHPU=";
   };
 
   env.CGO_ENABLED = 0;
 
-  ldflags = [ "-X github.com/mzz2017/gg/cmd.Version=${version}" "-s" "-w" ];
+  ldflags = [
+    "-X github.com/mzz2017/gg/cmd.Version=${version}"
+    "-s"
+    "-w"
+  ];
+
   vendorHash = "sha256-fnM4ycqDyruCdCA1Cr4Ki48xeQiTG4l5dLVuAafEm14=";
-  subPackages = [ "." ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd gg \
+    --bash completion/bash/gg \
+    --fish completion/fish/gg.fish \
+    --zsh completion/zsh/_gg
+  '';
 
   meta = with lib; {
     description = "Command-line tool for one-click proxy in your research and development without installing v2ray or anything else";
     homepage = "https://github.com/mzz2017/gg";
     license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ xyenon ];
+    maintainers = with maintainers; [
+      xyenon
+      oluceps
+    ];
     mainProgram = "gg";
     platforms = platforms.linux;
   };
