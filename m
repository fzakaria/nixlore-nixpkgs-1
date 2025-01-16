From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-ktop: remove duplicate
Date: Thu, 16 Jan 2025 15:56:23 +0000
Message-ID: <374336.patch.38b07bd7158c@nixpkgs.nixlore.dev>
In-Reply-To: <374336@nixpkgs.nixlore.dev>
References: <374336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374336/commits/38b07bd7158c108f29f26519054af6d2ca0b6cec
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Noah Markert <github@next-side.de>
---
 pkgs/by-name/kt/ktop/package.nix         | 42 ------------------------
 pkgs/by-name/ku/kubectl-ktop/package.nix | 19 ++++++++---
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 15 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/kt/ktop/package.nix

diff --git a/pkgs/by-name/kt/ktop/package.nix b/pkgs/by-name/kt/ktop/package.nix
deleted file mode 100644
index 10866a70c9ae..000000000000
--- a/pkgs/by-name/kt/ktop/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "ktop";
-  version = "0.4.1";
-  excludedPackages = [ ".ci" ];
-
-  src = fetchFromGitHub {
-    owner = "vladimirvivien";
-    repo = "ktop";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-5iFFYTZq5DcMYVnW90MKVDchVXzjXOPd5BeYcrqL9pQ=";
-  };
-
-  vendorHash = "sha256-qNrjyMMsFE2FmIJc46fYq08b3XFFZeLlspth5anjMm8=";
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/vladimirvivien/ktop/buildinfo.Version=v${finalAttrs.version}"
-  ];
-
-  postInstall = ''
-    rm $out/bin/hack
-  '';
-
-  doCheck = false;
-
-  meta = {
-    description = "Top-like tool for your Kubernetes cluster";
-    mainProgram = "ktop";
-    longDescription = ''
-      Following the tradition of Unix/Linux top tools, ktop is a tool that displays useful metrics information about nodes, pods, and other workload resources running in a Kubernetes cluster.
-    '';
-    homepage = "https://github.com/vladimirvivien/ktop/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ qjoly ];
-  };
-})
diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
index f3a992c51a2d..d1436a924e17 100644
--- a/pkgs/by-name/ku/kubectl-ktop/package.nix
+++ b/pkgs/by-name/ku/kubectl-ktop/package.nix
@@ -11,30 +11,39 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "vladimirvivien";
     repo = "ktop";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-CUMQsgXhypSSR1MC7hJtkZgRcM2/x6jsPVudIvRy9qM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CUMQsgXhypSSR1MC7hJtkZgRcM2/x6jsPVudIvRy9qM=";
   };
 
   vendorHash = "sha256-kSDbQFiZ8XMKyW7aYKe1s0pq038YC+RORCtMXFI+knA=";
 
-  subPackages = [ "." ];
+  excludedPackages = [ ".ci" ];
 
   ldflags = [
     "-s"
     "-w"
     "-X github.com/vladimirvivien/ktop/buildinfo.Version=v${finalAttrs.version}"
-    "-X github.com/vladimirvivien/ktop/buildinfo.GitSHA=${finalAttrs.src.rev}"
+    "-X github.com/vladimirvivien/ktop/buildinfo.GitSHA=${finalAttrs.src.tag}"
   ];
 
   postInstall = ''
     ln -s $out/bin/ktop $out/bin/kubectl-ktop
   '';
 
+  doCheck = false;
+
   meta = {
     description = "Top-like tool for your Kubernetes clusters";
+    mainProgram = "kubectl-ktop";
+    longDescription = ''
+      Following the tradition of Unix/Linux top tools, ktop is a tool that displays useful metrics information about nodes, pods, and other workload resources running in a Kubernetes cluster.
+    '';
     homepage = "https://github.com/vladimirvivien/ktop";
     changelog = "https://github.com/vladimirvivien/ktop/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.ivankovnatsky ];
+    maintainers = with lib.maintainers; [
+      qjoly
+      ivankovnatsky
+    ];
   };
 })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fbf39bc797ba..a0d2cfefd0f7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1202,6 +1202,7 @@ mapAliases {
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   ksmoothdock = throw "'ksmoothdock' has been removed, as Plasma 5 has reached end of life."; # Added 2026-05-01
   ktextaddons = throw "'ktextaddons' has been removed due to outdated KF5 dependencies. A Qt6 version is available at 'kdePackages.ktextaddons'."; # Added 2026-05-01
+  ktop = lib.warnOnInstantiate "'ktop' has been removed as duplicate of 'kubectl-ktop'" kubectl-ktop; # Added 2026-08-01
   kube3d = throw "'kube3d' has been renamed to/replaced by 'k3d'"; # Converted to throw 2025-10-27
   kubei = throw "'kubei' has been renamed to/replaced by 'kubeclarity'"; # Converted to throw 2025-10-27
   kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
