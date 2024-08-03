From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman-tui: move to by-name
Date: Sat, 03 Aug 2024 08:48:03 +0000
Message-ID: <331944.patch.b68a4382941c@nixpkgs.nixlore.dev>
In-Reply-To: <331944@nixpkgs.nixlore.dev>
References: <331944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331944/commits/b68a4382941c5eed7f4a2782b9b3ef175ce8d8cb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/podman-tui/default.nix     | 51 -------------------
 pkgs/by-name/po/podman-tui/package.nix        | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/podman-tui/default.nix
 create mode 100644 pkgs/by-name/po/podman-tui/package.nix

diff --git a/pkgs/applications/virtualization/podman-tui/default.nix b/pkgs/applications/virtualization/podman-tui/default.nix
deleted file mode 100644
index 0d7947a3f251..000000000000
--- a/pkgs/applications/virtualization/podman-tui/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, buildGoModule, testers, podman-tui }:
-
-buildGoModule rec {
-  pname = "podman-tui";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "containers";
-    repo = "podman-tui";
-    rev = "v${version}";
-    hash = "sha256-my/y2cgF7F0wk5VJKfmqotBrV3HPmRQGPjlSdMe7wXk=";
-  };
-
-  vendorHash = null;
-
-  CGO_ENABLED = 0;
-
-  tags = [ "containers_image_openpgp" "remote" ]
-    ++ lib.optional stdenv.isDarwin "darwin";
-
-  ldflags = [ "-s" "-w" ];
-
-  preCheck = ''
-    export USER=$(whoami)
-    export HOME="$(mktemp -d)"
-  '';
-
-  checkFlags =
-    let
-      skippedTests = [
-        # Disable flaky tests
-        "TestDialogs"
-        "TestVoldialogs"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = podman-tui;
-    command = "HOME=$(mktemp -d) podman-tui version";
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/containers/podman-tui";
-    description = "Podman Terminal UI";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "podman-tui";
-  };
-}
diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
new file mode 100644
index 000000000000..0d7947a3f251
--- /dev/null
+++ b/pkgs/by-name/po/podman-tui/package.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, fetchFromGitHub, buildGoModule, testers, podman-tui }:
+
+buildGoModule rec {
+  pname = "podman-tui";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "podman-tui";
+    rev = "v${version}";
+    hash = "sha256-my/y2cgF7F0wk5VJKfmqotBrV3HPmRQGPjlSdMe7wXk=";
+  };
+
+  vendorHash = null;
+
+  CGO_ENABLED = 0;
+
+  tags = [ "containers_image_openpgp" "remote" ]
+    ++ lib.optional stdenv.isDarwin "darwin";
+
+  ldflags = [ "-s" "-w" ];
+
+  preCheck = ''
+    export USER=$(whoami)
+    export HOME="$(mktemp -d)"
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Disable flaky tests
+        "TestDialogs"
+        "TestVoldialogs"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = podman-tui;
+    command = "HOME=$(mktemp -d) podman-tui version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/containers/podman-tui";
+    description = "Podman Terminal UI";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "podman-tui";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81c91856d6d9..b89589b1a40c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11708,8 +11708,6 @@ with pkgs;
 
   podman-compose = python3Packages.callPackage ../applications/virtualization/podman-compose { };
 
-  podman-tui = callPackage ../applications/virtualization/podman-tui { };
-
   podman-desktop = callPackage ../applications/virtualization/podman-desktop {};
 
   pods = callPackage ../applications/virtualization/pods { };
