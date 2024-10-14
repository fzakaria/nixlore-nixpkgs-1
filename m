From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stern: move to pkgs/by-name
Date: Mon, 14 Oct 2024 14:54:35 +0000
Message-ID: <348546.patch.049ee0417517@nixpkgs.nixlore.dev>
In-Reply-To: <348546@nixpkgs.nixlore.dev>
References: <348546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348546/commits/049ee0417517497be8537edf77c488c01932cc32
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/stern/default.nix      | 61 -------------------
 pkgs/by-name/st/stern/package.nix             | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/stern/default.nix
 create mode 100644 pkgs/by-name/st/stern/package.nix

diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
deleted file mode 100644
index b12003f8008a..000000000000
--- a/pkgs/applications/networking/cluster/stern/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  buildGoModule,
-  buildPackages,
-  fetchFromGitHub,
-  installShellFiles,
-  lib,
-  stdenv,
-  stern,
-  testers,
-}:
-
-buildGoModule rec {
-  pname = "stern";
-  version = "1.31.0";
-
-  src = fetchFromGitHub {
-    owner = "stern";
-    repo = "stern";
-    rev = "v${version}";
-    hash = "sha256-1jwjd9enO2rQnC+04brzfJKSutnkWLMPyZD0wAqHBfg=";
-  };
-
-  vendorHash = "sha256-IBOkx+y7EFQeQ0sumXiVRqKqHts4SOxB138Uz644cnc=";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/stern/stern/cmd.version=${version}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall =
-    let
-      stern = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "$out" else buildPackages.stern;
-    in
-    ''
-      for shell in bash zsh fish; do
-        ${stern}/bin/stern --completion $shell > stern.$shell
-        installShellCompletion stern.$shell
-      done
-    '';
-
-  passthru.tests.version = testers.testVersion {
-    package = stern;
-  };
-
-  meta = {
-    description = "Multi pod and container log tailing for Kubernetes";
-    changelog = "https://github.com/stern/stern/releases/tag/v${version}";
-    homepage = "https://github.com/stern/stern";
-    license = lib.licenses.asl20;
-    mainProgram = "stern";
-    maintainers = with lib.maintainers; [
-      mbode
-      preisschild
-    ];
-  };
-}
diff --git a/pkgs/by-name/st/stern/package.nix b/pkgs/by-name/st/stern/package.nix
new file mode 100644
index 000000000000..b12003f8008a
--- /dev/null
+++ b/pkgs/by-name/st/stern/package.nix
@@ -0,0 +1,61 @@
+{
+  buildGoModule,
+  buildPackages,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+  stern,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "stern";
+  version = "1.31.0";
+
+  src = fetchFromGitHub {
+    owner = "stern";
+    repo = "stern";
+    rev = "v${version}";
+    hash = "sha256-1jwjd9enO2rQnC+04brzfJKSutnkWLMPyZD0wAqHBfg=";
+  };
+
+  vendorHash = "sha256-IBOkx+y7EFQeQ0sumXiVRqKqHts4SOxB138Uz644cnc=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/stern/stern/cmd.version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    let
+      stern = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "$out" else buildPackages.stern;
+    in
+    ''
+      for shell in bash zsh fish; do
+        ${stern}/bin/stern --completion $shell > stern.$shell
+        installShellCompletion stern.$shell
+      done
+    '';
+
+  passthru.tests.version = testers.testVersion {
+    package = stern;
+  };
+
+  meta = {
+    description = "Multi pod and container log tailing for Kubernetes";
+    changelog = "https://github.com/stern/stern/releases/tag/v${version}";
+    homepage = "https://github.com/stern/stern";
+    license = lib.licenses.asl20;
+    mainProgram = "stern";
+    maintainers = with lib.maintainers; [
+      mbode
+      preisschild
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 491f6c861dea..d6d18d1e978c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37921,8 +37921,6 @@ with pkgs;
 
   stepreduce = callPackage ../applications/misc/stepreduce { };
 
-  stern = callPackage ../applications/networking/cluster/stern { };
-
   streamripper = callPackage ../applications/audio/streamripper { };
 
   sqsh = callPackage ../development/tools/sqsh { };
