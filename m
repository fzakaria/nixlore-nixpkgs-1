From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic: move to pkgs/by-name
Date: Sun, 01 Jun 2025 05:42:55 +0000
Message-ID: <412836.patch.3818c930177c@nixpkgs.nixlore.dev>
In-Reply-To: <412836@nixpkgs.nixlore.dev>
References: <412836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412836/commits/3818c930177ca888669f6f55afb7fd79b827109a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ting-restore-with-permission-failure.patch | 25 +++++++
 pkgs/by-name/re/restic/package.nix            | 74 +++++++++++++++++++
 ...ting-restore-with-permission-failure.patch | 25 -------
 pkgs/tools/backup/restic/default.nix          | 74 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 99 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch
 create mode 100644 pkgs/by-name/re/restic/package.nix
 delete mode 100644 pkgs/tools/backup/restic/0001-Skip-testing-restore-with-permission-failure.patch
 delete mode 100644 pkgs/tools/backup/restic/default.nix

diff --git a/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch b/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch
new file mode 100644
index 000000000000..10664b57254c
--- /dev/null
+++ b/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch
@@ -0,0 +1,25 @@
+From 72f7d8abee34107b815e49540f2fad7f1ab0b2cc Mon Sep 17 00:00:00 2001
+From: Simon Bruder <simon@sbruder.de>
+Date: Thu, 25 Feb 2021 09:20:51 +0100
+Subject: [PATCH] Skip testing restore with permission failure
+
+The test fails in sandboxed builds.
+---
+ cmd/restic/cmd_restore_integration_test.go | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/cmd/restic/cmd_restore_integration_test.go b/cmd/restic/cmd_restore_integration_test.go
+index 2c7cbe1fb..f25f13754 100644
+--- a/cmd/restic/cmd_restore_integration_test.go
++++ b/cmd/restic/cmd_restore_integration_test.go
+@@ -200,6 +200,7 @@ func TestRestoreLatest(t *testing.T) {
+ }
+ 
+ func TestRestoreWithPermissionFailure(t *testing.T) {
++	t.Skip("Skipping testing restore with permission failure")
+ 	env, cleanup := withTestEnvironment(t)
+ 	defer cleanup()
+ 
+-- 
+2.41.0
+
diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
new file mode 100644
index 000000000000..e4723e357a41
--- /dev/null
+++ b/pkgs/by-name/re/restic/package.nix
@@ -0,0 +1,74 @@
+{
+  stdenv,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  nixosTests,
+  rclone,
+  python3,
+}:
+
+buildGoModule rec {
+  pname = "restic";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "restic";
+    repo = "restic";
+    rev = "v${version}";
+    hash = "sha256-odyKcpNAhk1dlVBhjrtmgKjWTOCMtooYOJ5p0J9OUFY=";
+  };
+
+  patches = [
+    # The TestRestoreWithPermissionFailure test fails in Nix’s build sandbox
+    ./0001-Skip-testing-restore-with-permission-failure.patch
+  ];
+
+  vendorHash = "sha256-cxOwVf1qZXJbDZC/7cGnKPNpwJnAk3OunKVZpwtI8pI=";
+
+  subPackages = [ "cmd/restic" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  nativeCheckInputs = [ python3 ];
+
+  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    restic = nixosTests.restic;
+  };
+
+  postPatch = ''
+    rm cmd/restic/cmd_mount_integration_test.go
+  '';
+
+  postInstall =
+    ''
+      wrapProgram $out/bin/restic --prefix PATH : '${rclone}/bin'
+    ''
+    + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+      $out/bin/restic generate \
+        --bash-completion restic.bash \
+        --fish-completion restic.fish \
+        --zsh-completion restic.zsh \
+        --man .
+      installShellCompletion restic.{bash,fish,zsh}
+      installManPage *.1
+    '';
+
+  meta = with lib; {
+    homepage = "https://restic.net";
+    changelog = "https://github.com/restic/restic/blob/${src.rev}/CHANGELOG.md";
+    description = "Backup program that is fast, efficient and secure";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.bsd2;
+    maintainers = [
+      maintainers.mbrgm
+      maintainers.dotlambda
+    ];
+    mainProgram = "restic";
+  };
+}
diff --git a/pkgs/tools/backup/restic/0001-Skip-testing-restore-with-permission-failure.patch b/pkgs/tools/backup/restic/0001-Skip-testing-restore-with-permission-failure.patch
deleted file mode 100644
index 10664b57254c..000000000000
--- a/pkgs/tools/backup/restic/0001-Skip-testing-restore-with-permission-failure.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 72f7d8abee34107b815e49540f2fad7f1ab0b2cc Mon Sep 17 00:00:00 2001
-From: Simon Bruder <simon@sbruder.de>
-Date: Thu, 25 Feb 2021 09:20:51 +0100
-Subject: [PATCH] Skip testing restore with permission failure
-
-The test fails in sandboxed builds.
----
- cmd/restic/cmd_restore_integration_test.go | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/cmd/restic/cmd_restore_integration_test.go b/cmd/restic/cmd_restore_integration_test.go
-index 2c7cbe1fb..f25f13754 100644
---- a/cmd/restic/cmd_restore_integration_test.go
-+++ b/cmd/restic/cmd_restore_integration_test.go
-@@ -200,6 +200,7 @@ func TestRestoreLatest(t *testing.T) {
- }
- 
- func TestRestoreWithPermissionFailure(t *testing.T) {
-+	t.Skip("Skipping testing restore with permission failure")
- 	env, cleanup := withTestEnvironment(t)
- 	defer cleanup()
- 
--- 
-2.41.0
-
diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
deleted file mode 100644
index e4723e357a41..000000000000
--- a/pkgs/tools/backup/restic/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  makeWrapper,
-  nixosTests,
-  rclone,
-  python3,
-}:
-
-buildGoModule rec {
-  pname = "restic";
-  version = "0.18.0";
-
-  src = fetchFromGitHub {
-    owner = "restic";
-    repo = "restic";
-    rev = "v${version}";
-    hash = "sha256-odyKcpNAhk1dlVBhjrtmgKjWTOCMtooYOJ5p0J9OUFY=";
-  };
-
-  patches = [
-    # The TestRestoreWithPermissionFailure test fails in Nix’s build sandbox
-    ./0001-Skip-testing-restore-with-permission-failure.patch
-  ];
-
-  vendorHash = "sha256-cxOwVf1qZXJbDZC/7cGnKPNpwJnAk3OunKVZpwtI8pI=";
-
-  subPackages = [ "cmd/restic" ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  nativeCheckInputs = [ python3 ];
-
-  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    restic = nixosTests.restic;
-  };
-
-  postPatch = ''
-    rm cmd/restic/cmd_mount_integration_test.go
-  '';
-
-  postInstall =
-    ''
-      wrapProgram $out/bin/restic --prefix PATH : '${rclone}/bin'
-    ''
-    + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-      $out/bin/restic generate \
-        --bash-completion restic.bash \
-        --fish-completion restic.fish \
-        --zsh-completion restic.zsh \
-        --man .
-      installShellCompletion restic.{bash,fish,zsh}
-      installManPage *.1
-    '';
-
-  meta = with lib; {
-    homepage = "https://restic.net";
-    changelog = "https://github.com/restic/restic/blob/${src.rev}/CHANGELOG.md";
-    description = "Backup program that is fast, efficient and secure";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.bsd2;
-    maintainers = [
-      maintainers.mbrgm
-      maintainers.dotlambda
-    ];
-    mainProgram = "restic";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad78a925f9a5..72f48d524101 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10887,8 +10887,6 @@ with pkgs;
 
   rake = callPackage ../development/tools/build-managers/rake { };
 
-  restic = callPackage ../tools/backup/restic { };
-
   rethinkdb = callPackage ../servers/nosql/rethinkdb {
     stdenv = clangStdenv;
     libtool = cctools;
