From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notation: move to by-name
Date: Thu, 29 Aug 2024 07:11:24 +0000
Message-ID: <338121.patch.d931a1bebc81@nixpkgs.nixlore.dev>
In-Reply-To: <338121@nixpkgs.nixlore.dev>
References: <338121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338121/commits/d931a1bebc8128781495afb51672d35b647aad57
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notation/package.nix     | 49 ++++++++++++++++++++++++
 pkgs/tools/security/notation/default.nix | 49 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/no/notation/package.nix
 delete mode 100644 pkgs/tools/security/notation/default.nix

diff --git a/pkgs/by-name/no/notation/package.nix b/pkgs/by-name/no/notation/package.nix
new file mode 100644
index 000000000000..3afd7bd27f2f
--- /dev/null
+++ b/pkgs/by-name/no/notation/package.nix
@@ -0,0 +1,49 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, notation }:
+
+buildGoModule rec {
+  pname = "notation";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "notaryproject";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Pi4Ddlx8G4dRDz79yTiPBf6gf0wsvoE9CuyeVGrHst0=";
+  };
+
+  vendorHash = "sha256-REJPSBLXzIPAmxwzckufTqJvZCWUUkJLBmHTx2nv9QM=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  # This is a Go sub-module and cannot be built directly (e2e tests).
+  excludedPackages = [ "./test" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/notaryproject/notation/internal/version.Version=${version}"
+    "-X github.com/notaryproject/notation/internal/version.BuildMetadata="
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd notation \
+      --bash <($out/bin/notation completion bash) \
+      --fish <($out/bin/notation completion fish) \
+      --zsh <($out/bin/notation completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = notation;
+    command = "notation version";
+  };
+
+  meta = with lib; {
+    description = "CLI tool to sign and verify OCI artifacts and container images";
+    homepage = "https://notaryproject.dev/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "notation";
+  };
+}
diff --git a/pkgs/tools/security/notation/default.nix b/pkgs/tools/security/notation/default.nix
deleted file mode 100644
index 3afd7bd27f2f..000000000000
--- a/pkgs/tools/security/notation/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, notation }:
-
-buildGoModule rec {
-  pname = "notation";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "notaryproject";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Pi4Ddlx8G4dRDz79yTiPBf6gf0wsvoE9CuyeVGrHst0=";
-  };
-
-  vendorHash = "sha256-REJPSBLXzIPAmxwzckufTqJvZCWUUkJLBmHTx2nv9QM=";
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  # This is a Go sub-module and cannot be built directly (e2e tests).
-  excludedPackages = [ "./test" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/notaryproject/notation/internal/version.Version=${version}"
-    "-X github.com/notaryproject/notation/internal/version.BuildMetadata="
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd notation \
-      --bash <($out/bin/notation completion bash) \
-      --fish <($out/bin/notation completion fish) \
-      --zsh <($out/bin/notation completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = notation;
-    command = "notation version";
-  };
-
-  meta = with lib; {
-    description = "CLI tool to sign and verify OCI artifacts and container images";
-    homepage = "https://notaryproject.dev/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "notation";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00d7e4813468..974fd41b140f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10779,8 +10779,6 @@ with pkgs;
 
   noisetorch = callPackage ../applications/audio/noisetorch { };
 
-  notation = callPackage ../tools/security/notation { };
-
   notify-osd = callPackage ../applications/misc/notify-osd { };
 
   notes = qt6Packages.callPackage ../applications/office/notes {
