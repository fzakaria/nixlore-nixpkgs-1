From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buf: 1.42.0 -> 1.44.0
Date: Sun, 06 Oct 2024 07:02:58 +0000
Message-ID: <346804.patch.16b59bd2912e@nixpkgs.nixlore.dev>
In-Reply-To: <346804@nixpkgs.nixlore.dev>
References: <346804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346804/commits/16b59bd2912ec2fe33c8b266b8ff828d57a35363
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buf/package.nix               | 86 +++++++++++++++++++
 pkgs/by-name/bu/buf/skip_broken_tests.patch   | 15 ++++
 pkgs/development/tools/buf/default.nix        | 82 ------------------
 .../tools/buf/skip_broken_tests.patch         | 15 ----
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 101 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/bu/buf/package.nix
 create mode 100644 pkgs/by-name/bu/buf/skip_broken_tests.patch
 delete mode 100644 pkgs/development/tools/buf/default.nix
 delete mode 100644 pkgs/development/tools/buf/skip_broken_tests.patch

diff --git a/pkgs/by-name/bu/buf/package.nix b/pkgs/by-name/bu/buf/package.nix
new file mode 100644
index 000000000000..5f8bfc30ebb8
--- /dev/null
+++ b/pkgs/by-name/bu/buf/package.nix
@@ -0,0 +1,86 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, protobuf_26
+, git
+, testers
+, buf
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "buf";
+  version = "1.44.0";
+
+  src = fetchFromGitHub {
+    owner = "bufbuild";
+    repo = "buf";
+    rev = "v${version}";
+    hash = "sha256-I0Y9gsNqCFLR2Bkt55HyER6wznTNoZW5345zUmuOFXQ=";
+  };
+
+  vendorHash = "sha256-4ykve9X//ckYPDkq76i0ojOiyzjrPJ/J2z7mA5giWKE=";
+
+  patches = [
+    # Skip a test that requires networking to be available to work.
+    ./skip_broken_tests.patch
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" ];
+
+  nativeCheckInputs = [
+    git # Required for TestGitCloner
+    protobuf_26 # Required for buftesting.GetProtocFilePaths
+  ];
+
+  checkFlags = [
+    "-skip=TestWorkspaceGit"
+  ];
+
+  preCheck = ''
+    # For WebAssembly runtime tests
+    GOOS=wasip1 GOARCH=wasm go build -o $GOPATH/bin/buf-plugin-suffix.wasm \
+      ./private/bufpkg/bufcheck/internal/cmd/buf-plugin-suffix
+
+    # The tests need access to some of the built utilities
+    export PATH="$PATH:$GOPATH/bin"
+  '';
+
+  # Allow tests that bind or connect to localhost on macOS.
+  __darwinAllowLocalNetworking = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # Binaries
+    # Only install required binaries, don't install testing binaries
+    for FILE in buf protoc-gen-buf-breaking protoc-gen-buf-lint; do
+      install -D -m 555 -t $out/bin $GOPATH/bin/$FILE
+    done
+
+    # Completions
+    installShellCompletion --cmd buf \
+      --bash <($GOPATH/bin/buf completion bash) \
+      --fish <($GOPATH/bin/buf completion fish) \
+      --zsh <($GOPATH/bin/buf completion zsh)
+
+    # Man Pages
+    mkdir man && $GOPATH/bin/buf manpages man
+    installManPage man/*
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion { package = buf; };
+
+  meta = with lib; {
+    homepage = "https://buf.build";
+    changelog = "https://github.com/bufbuild/buf/releases/tag/v${version}";
+    description = "Create consistent Protobuf APIs that preserve compatibility and comply with design best-practices";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jk lrewega aaronjheng ];
+    mainProgram = "buf";
+  };
+}
diff --git a/pkgs/by-name/bu/buf/skip_broken_tests.patch b/pkgs/by-name/bu/buf/skip_broken_tests.patch
new file mode 100644
index 000000000000..8bde6a9f70bf
--- /dev/null
+++ b/pkgs/by-name/bu/buf/skip_broken_tests.patch
@@ -0,0 +1,15 @@
+diff --git a/private/buf/buftesting/buftesting.go b/private/buf/buftesting/buftesting.go
+index 1c650077..5422f703 100644
+--- a/private/buf/buftesting/buftesting.go
++++ b/private/buf/buftesting/buftesting.go
+@@ -106,6 +106,10 @@ func RunActualProtoc(
+ 
+ // GetGoogleapisDirPath gets the path to a clone of googleapis.
+ func GetGoogleapisDirPath(t *testing.T, buftestingDirPath string) string {
++	// Requires network access, which is not available during
++	// the nixpkgs sandboxed build
++	t.Skip()
++
+ 	googleapisDirPath := filepath.Join(buftestingDirPath, testGoogleapisDirPath)
+ 	require.NoError(
+ 		t,
diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
deleted file mode 100644
index 95fa7c96c2bf..000000000000
--- a/pkgs/development/tools/buf/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, protobuf_26
-, git
-, testers
-, buf
-, installShellFiles
-}:
-
-buildGoModule rec {
-  pname = "buf";
-  version = "1.42.0";
-
-  src = fetchFromGitHub {
-    owner = "bufbuild";
-    repo = "buf";
-    rev = "v${version}";
-    hash = "sha256-T4cEl2aT6F/IamCd1FxomYxqGpbcbXzPtEu0AJUyJJU=";
-  };
-
-  vendorHash = "sha256-apF3FpVlwonm76d0Ue7TMPDIRW0BNkZXWMLgh1+mmvo=";
-
-  patches = [
-    # Skip a test that requires networking to be available to work.
-    ./skip_broken_tests.patch
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" ];
-
-  nativeCheckInputs = [
-    git # Required for TestGitCloner
-    protobuf_26 # Required for buftesting.GetProtocFilePaths
-  ];
-
-  checkFlags = [
-    "-skip=TestWorkspaceGit"
-  ];
-
-  preCheck = ''
-    # The tests need access to some of the built utilities
-    export PATH="$PATH:$GOPATH/bin"
-  '';
-
-  # Allow tests that bind or connect to localhost on macOS.
-  __darwinAllowLocalNetworking = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    # Binaries
-    # Only install required binaries, don't install testing binaries
-    for FILE in buf protoc-gen-buf-breaking protoc-gen-buf-lint; do
-      install -D -m 555 -t $out/bin $GOPATH/bin/$FILE
-    done
-
-    # Completions
-    installShellCompletion --cmd buf \
-      --bash <($GOPATH/bin/buf completion bash) \
-      --fish <($GOPATH/bin/buf completion fish) \
-      --zsh <($GOPATH/bin/buf completion zsh)
-
-    # Man Pages
-    mkdir man && $GOPATH/bin/buf manpages man
-    installManPage man/*
-
-    runHook postInstall
-  '';
-
-  passthru.tests.version = testers.testVersion { package = buf; };
-
-  meta = with lib; {
-    homepage = "https://buf.build";
-    changelog = "https://github.com/bufbuild/buf/releases/tag/v${version}";
-    description = "Create consistent Protobuf APIs that preserve compatibility and comply with design best-practices";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ jk lrewega aaronjheng ];
-    mainProgram = "buf";
-  };
-}
diff --git a/pkgs/development/tools/buf/skip_broken_tests.patch b/pkgs/development/tools/buf/skip_broken_tests.patch
deleted file mode 100644
index 8bde6a9f70bf..000000000000
--- a/pkgs/development/tools/buf/skip_broken_tests.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/private/buf/buftesting/buftesting.go b/private/buf/buftesting/buftesting.go
-index 1c650077..5422f703 100644
---- a/private/buf/buftesting/buftesting.go
-+++ b/private/buf/buftesting/buftesting.go
-@@ -106,6 +106,10 @@ func RunActualProtoc(
- 
- // GetGoogleapisDirPath gets the path to a clone of googleapis.
- func GetGoogleapisDirPath(t *testing.T, buftestingDirPath string) string {
-+	// Requires network access, which is not available during
-+	// the nixpkgs sandboxed build
-+	t.Skip()
-+
- 	googleapisDirPath := filepath.Join(buftestingDirPath, testGoogleapisDirPath)
- 	require.NoError(
- 		t,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ecb984fb667..0ca59a20ba25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -351,8 +351,6 @@ with pkgs;
 
   brev-cli = callPackage ../development/misc/brev-cli { };
 
-  buf = callPackage ../development/tools/buf { };
-
   cbfmt = callPackage ../development/tools/cbfmt { };
 
   circumflex = callPackage ../applications/networking/circumflex { };
