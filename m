From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glab: move to by-name
Date: Wed, 09 Oct 2024 17:51:57 +0000
Message-ID: <347557.patch.8aa196d3a3fa@nixpkgs.nixlore.dev>
In-Reply-To: <347557@nixpkgs.nixlore.dev>
References: <347557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347557/commits/8aa196d3a3fa381d951200a0724a9903b22f67f5
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/glab/default.nix       | 48 -------------------
 pkgs/by-name/gl/glab/package.nix              | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/version-management/glab/default.nix
 create mode 100644 pkgs/by-name/gl/glab/package.nix

diff --git a/pkgs/applications/version-management/glab/default.nix b/pkgs/applications/version-management/glab/default.nix
deleted file mode 100644
index 31af00105113..000000000000
--- a/pkgs/applications/version-management/glab/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, buildGoModule, fetchFromGitLab, installShellFiles, stdenv }:
-
-buildGoModule rec {
-  pname = "glab";
-  version = "1.45.0";
-
-  src = fetchFromGitLab {
-    owner = "gitlab-org";
-    repo = "cli";
-    rev = "v${version}";
-    hash = "sha256-jTpddpS+FYSQg2aRxQiVlG+bitiIqmZ4kxOJLPZkICo=";
-  };
-
-  vendorHash = "sha256-o0sYObTeDgG+3X3YEnDbk1h4DkEiMwEgYMF7hGjCL3Q=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  preCheck = ''
-    # failed to read configuration:  mkdir /homeless-shelter: permission denied
-    export HOME=$TMPDIR
-  '';
-
-  subPackages = [ "cmd/glab" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-    make manpage
-    installManPage share/man/man1/*
-    installShellCompletion --cmd glab \
-      --bash <($out/bin/glab completion -s bash) \
-      --fish <($out/bin/glab completion -s fish) \
-      --zsh <($out/bin/glab completion -s zsh)
-  '';
-
-  meta = with lib; {
-    description = "GitLab CLI tool bringing GitLab to your command line";
-    license = licenses.mit;
-    homepage = "https://gitlab.com/gitlab-org/cli";
-    changelog = "https://gitlab.com/gitlab-org/cli/-/releases/v${version}";
-    maintainers = with maintainers; [ freezeboy ];
-    mainProgram = "glab";
-  };
-}
diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
new file mode 100644
index 000000000000..31af00105113
--- /dev/null
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -0,0 +1,48 @@
+{ lib, buildGoModule, fetchFromGitLab, installShellFiles, stdenv }:
+
+buildGoModule rec {
+  pname = "glab";
+  version = "1.45.0";
+
+  src = fetchFromGitLab {
+    owner = "gitlab-org";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-jTpddpS+FYSQg2aRxQiVlG+bitiIqmZ4kxOJLPZkICo=";
+  };
+
+  vendorHash = "sha256-o0sYObTeDgG+3X3YEnDbk1h4DkEiMwEgYMF7hGjCL3Q=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  preCheck = ''
+    # failed to read configuration:  mkdir /homeless-shelter: permission denied
+    export HOME=$TMPDIR
+  '';
+
+  subPackages = [ "cmd/glab" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    make manpage
+    installManPage share/man/man1/*
+    installShellCompletion --cmd glab \
+      --bash <($out/bin/glab completion -s bash) \
+      --fish <($out/bin/glab completion -s fish) \
+      --zsh <($out/bin/glab completion -s zsh)
+  '';
+
+  meta = with lib; {
+    description = "GitLab CLI tool bringing GitLab to your command line";
+    license = licenses.mit;
+    homepage = "https://gitlab.com/gitlab-org/cli";
+    changelog = "https://gitlab.com/gitlab-org/cli/-/releases/v${version}";
+    maintainers = with maintainers; [ freezeboy ];
+    mainProgram = "glab";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11c6eeb65b4f..3207ea33d80a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2382,8 +2382,6 @@ with pkgs;
 
   gitweb = callPackage ../applications/version-management/gitweb { };
 
-  glab = callPackage ../applications/version-management/glab { };
-
   glitter = callPackage ../applications/version-management/glitter { };
 
   globalping-cli = callPackage ../tools/networking/globalping-cli { };
