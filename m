From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] git-lfs: move to by-name
Date: Wed, 04 Dec 2024 15:41:17 +0000
Message-ID: <361797.patch.381e652552f5@nixpkgs.nixlore.dev>
In-Reply-To: <361797@nixpkgs.nixlore.dev>
References: <361797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361797/commits/381e652552f5ed8c80364d413dd1f69ba236d7ab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-lfs/default.nix    | 76 -------------------
 pkgs/by-name/gi/git-lfs/package.nix           | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 76 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-lfs/default.nix
 create mode 100644 pkgs/by-name/gi/git-lfs/package.nix

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
deleted file mode 100644
index eb6b52c2809a..000000000000
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  asciidoctor,
-  installShellFiles,
-  git,
-  testers,
-  git-lfs,
-  stdenv,
-}:
-
-buildGoModule rec {
-  pname = "git-lfs";
-  version = "3.6.0";
-
-  src = fetchFromGitHub {
-    owner = "git-lfs";
-    repo = "git-lfs";
-    rev = "v${version}";
-    hash = "sha256-PpNdbvtDAZDT43yyEkUvnhfUTAMM+mYImb3dVbAVPic=";
-  };
-
-  vendorHash = "sha256-JT0r/hs7ZRtsYh4aXy+v8BjwiLvRJ10e4yRirqmWVW0=";
-
-  nativeBuildInputs = [
-    asciidoctor
-    installShellFiles
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/git-lfs/git-lfs/v${lib.versions.major version}/config.Vendor=${version}"
-  ];
-
-  subPackages = [ "." ];
-
-  preBuild = ''
-    GOARCH= go generate ./commands
-  '';
-
-  postBuild = ''
-    make man
-  '';
-
-  nativeCheckInputs = [ git ];
-
-  preCheck = ''
-    unset subPackages
-  '';
-
-  postInstall =
-    ''
-      installManPage man/man*/*
-    ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd git-lfs \
-        --bash <($out/bin/git-lfs completion bash) \
-        --fish <($out/bin/git-lfs completion fish) \
-        --zsh <($out/bin/git-lfs completion zsh)
-    '';
-
-  passthru.tests.version = testers.testVersion {
-    package = git-lfs;
-  };
-
-  meta = with lib; {
-    description = "Git extension for versioning large files";
-    homepage = "https://git-lfs.github.com/";
-    changelog = "https://github.com/git-lfs/git-lfs/raw/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ twey ];
-    mainProgram = "git-lfs";
-  };
-}
diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
new file mode 100644
index 000000000000..eb6b52c2809a
--- /dev/null
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  asciidoctor,
+  installShellFiles,
+  git,
+  testers,
+  git-lfs,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "git-lfs";
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "git-lfs";
+    repo = "git-lfs";
+    rev = "v${version}";
+    hash = "sha256-PpNdbvtDAZDT43yyEkUvnhfUTAMM+mYImb3dVbAVPic=";
+  };
+
+  vendorHash = "sha256-JT0r/hs7ZRtsYh4aXy+v8BjwiLvRJ10e4yRirqmWVW0=";
+
+  nativeBuildInputs = [
+    asciidoctor
+    installShellFiles
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/git-lfs/git-lfs/v${lib.versions.major version}/config.Vendor=${version}"
+  ];
+
+  subPackages = [ "." ];
+
+  preBuild = ''
+    GOARCH= go generate ./commands
+  '';
+
+  postBuild = ''
+    make man
+  '';
+
+  nativeCheckInputs = [ git ];
+
+  preCheck = ''
+    unset subPackages
+  '';
+
+  postInstall =
+    ''
+      installManPage man/man*/*
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd git-lfs \
+        --bash <($out/bin/git-lfs completion bash) \
+        --fish <($out/bin/git-lfs completion fish) \
+        --zsh <($out/bin/git-lfs completion zsh)
+    '';
+
+  passthru.tests.version = testers.testVersion {
+    package = git-lfs;
+  };
+
+  meta = with lib; {
+    description = "Git extension for versioning large files";
+    homepage = "https://git-lfs.github.com/";
+    changelog = "https://github.com/git-lfs/git-lfs/raw/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ twey ];
+    mainProgram = "git-lfs";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ecb5f048666..b03480b0e3c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1243,8 +1243,6 @@ with pkgs;
 
   git-imerge = python3Packages.callPackage ../applications/version-management/git-imerge { };
 
-  git-lfs = lowPrio (callPackage ../applications/version-management/git-lfs { });
-
   git-machete = python3Packages.callPackage ../applications/version-management/git-machete { };
 
   git-ps-rs = callPackage ../development/tools/git-ps-rs {
