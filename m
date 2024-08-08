From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] okteto: move to by-name
Date: Thu, 08 Aug 2024 11:49:15 +0000
Message-ID: <333215.patch.1a905d79fe1c@nixpkgs.nixlore.dev>
In-Reply-To: <333215@nixpkgs.nixlore.dev>
References: <333215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333215/commits/1a905d79fe1c1b8437d4b27e7fbcf0477dfc9b7f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okteto/package.nix        | 73 +++++++++++++++++++++++
 pkgs/development/tools/okteto/default.nix | 73 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ok/okteto/package.nix
 delete mode 100644 pkgs/development/tools/okteto/default.nix

diff --git a/pkgs/by-name/ok/okteto/package.nix b/pkgs/by-name/ok/okteto/package.nix
new file mode 100644
index 000000000000..4c224be33ddf
--- /dev/null
+++ b/pkgs/by-name/ok/okteto/package.nix
@@ -0,0 +1,73 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, okteto }:
+
+buildGoModule rec {
+  pname = "okteto";
+  version = "2.29.3";
+
+  src = fetchFromGitHub {
+    owner = "okteto";
+    repo = "okteto";
+    rev = version;
+    hash = "sha256-aU2yH33HVg9CHA5+NOWZUmhRC7W6yMjKIwyDM8E4e2g=";
+  };
+
+  vendorHash = "sha256-7XZImCS9hv8ILYfGcoY3tMk0grswWbfpQrBKhghTfsY=";
+
+  postPatch = ''
+    # Disable some tests that need file system & network access.
+    find cmd -name "*_test.go" | xargs rm -f
+    rm -f pkg/analytics/track_test.go
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  excludedPackages = [ "integration" "samples" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/okteto/okteto/pkg/config.VersionString=${version}"
+  ];
+
+  tags = [ "osusergo" "netgo" "static_build" ];
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        # require network access
+        "TestCreateDockerfile"
+
+        # access file system
+        "Test_translateDeployment"
+        "Test_translateStatefulSet"
+        "Test_translateJobWithoutVolumes"
+        "Test_translateJobWithVolumes"
+        "Test_translateService"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  postInstall = ''
+    installShellCompletion --cmd okteto \
+      --bash <($out/bin/okteto completion bash) \
+      --fish <($out/bin/okteto completion fish) \
+      --zsh <($out/bin/okteto completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = okteto;
+    command = "HOME=\"$(mktemp -d)\" okteto version";
+  };
+
+  meta = with lib; {
+    description = "Develop your applications directly in your Kubernetes Cluster";
+    homepage = "https://okteto.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "okteto";
+  };
+}
diff --git a/pkgs/development/tools/okteto/default.nix b/pkgs/development/tools/okteto/default.nix
deleted file mode 100644
index 4c224be33ddf..000000000000
--- a/pkgs/development/tools/okteto/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, okteto }:
-
-buildGoModule rec {
-  pname = "okteto";
-  version = "2.29.3";
-
-  src = fetchFromGitHub {
-    owner = "okteto";
-    repo = "okteto";
-    rev = version;
-    hash = "sha256-aU2yH33HVg9CHA5+NOWZUmhRC7W6yMjKIwyDM8E4e2g=";
-  };
-
-  vendorHash = "sha256-7XZImCS9hv8ILYfGcoY3tMk0grswWbfpQrBKhghTfsY=";
-
-  postPatch = ''
-    # Disable some tests that need file system & network access.
-    find cmd -name "*_test.go" | xargs rm -f
-    rm -f pkg/analytics/track_test.go
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  excludedPackages = [ "integration" "samples" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/okteto/okteto/pkg/config.VersionString=${version}"
-  ];
-
-  tags = [ "osusergo" "netgo" "static_build" ];
-
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
-  checkFlags =
-    let
-      skippedTests = [
-        # require network access
-        "TestCreateDockerfile"
-
-        # access file system
-        "Test_translateDeployment"
-        "Test_translateStatefulSet"
-        "Test_translateJobWithoutVolumes"
-        "Test_translateJobWithVolumes"
-        "Test_translateService"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  postInstall = ''
-    installShellCompletion --cmd okteto \
-      --bash <($out/bin/okteto completion bash) \
-      --fish <($out/bin/okteto completion fish) \
-      --zsh <($out/bin/okteto completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = okteto;
-    command = "HOME=\"$(mktemp -d)\" okteto version";
-  };
-
-  meta = with lib; {
-    description = "Develop your applications directly in your Kubernetes Cluster";
-    homepage = "https://okteto.com/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "okteto";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3213f4a8bee..51a3b33760b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32346,8 +32346,6 @@ with pkgs;
 
   odin2 = callPackage ../applications/audio/odin2 { };
 
-  okteto = callPackage ../development/tools/okteto { };
-
   onmetal-image = callPackage ../tools/virtualization/onmetal-image { };
 
   opcr-policy = callPackage ../development/tools/opcr-policy { };
