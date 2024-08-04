From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] scaleway-cli: moved to by-name
Date: Sun, 04 Aug 2024 06:10:58 +0000
Message-ID: <332171.patch.8283321d14ec@nixpkgs.nixlore.dev>
In-Reply-To: <332171@nixpkgs.nixlore.dev>
References: <332171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332171/commits/8283321d14ec1f68064200953b4f47d201d7e0a9
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scaleway-cli/package.nix  | 61 +++++++++++++++++++++++
 pkgs/tools/admin/scaleway-cli/default.nix | 61 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/sc/scaleway-cli/package.nix
 delete mode 100644 pkgs/tools/admin/scaleway-cli/default.nix

diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
new file mode 100644
index 000000000000..3939c25b67bf
--- /dev/null
+++ b/pkgs/by-name/sc/scaleway-cli/package.nix
@@ -0,0 +1,61 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "scaleway-cli";
+  version = "2.34.0";
+
+  src = fetchFromGitHub {
+    owner = "scaleway";
+    repo = "scaleway-cli";
+    rev = "v${version}";
+    sha256 = "sha256-Ynhom4WX1ME6/uI0HQ83S1DgLYN1HjUxKk5CUL/Fgzk=";
+  };
+
+  vendorHash = "sha256-FHvppbAAKW2Nf5GKhMWoMuOgqAp6deOSE61hg7dASqo=";
+
+  ldflags = [
+    "-w"
+    "-extldflags"
+    "-static"
+    "-X main.Version=${version}"
+    "-X main.GitCommit=ref/tags/${version}"
+    "-X main.GitBranch=HEAD"
+    "-X main.BuildDate=unknown"
+  ];
+
+  doCheck = true;
+
+  # Some tests require access to scaleway's API, failing when sandboxed
+  preCheck = ''
+    substituteInPlace core/bootstrap_test.go \
+      --replace-warn "TestInterruptError" "SkipInterruptError"
+    substituteInPlace internal/e2e/errors_test.go \
+      --replace-warn "TestStandardErrors" "SkipStandardErrors"
+    substituteInPlace internal/e2e/human_test.go \
+      --replace-warn "TestTestCommand" "SkipTestCommand" \
+      --replace-warn "TestHumanCreate" "SkipHumanCreate" \
+      --replace-warn "TestHumanList" "SkipHumanList" \
+      --replace-warn "TestHumanUpdate" "SkipHumanUpdate" \
+      --replace-warn "TestHumanGet" "SkipHumanGet" \
+      --replace-warn "TestHumanDelete" "SkipHumanDelete"
+    substituteInPlace internal/e2e/sdk_errors_test.go \
+      --replace-warn "TestSdkStandardErrors" "SkipSdkStandardErrors"
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/scw --help
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "Interact with Scaleway API from the command line";
+    homepage = "https://github.com/scaleway/scaleway-cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nickhu techknowlogick kashw2 ];
+  };
+}
diff --git a/pkgs/tools/admin/scaleway-cli/default.nix b/pkgs/tools/admin/scaleway-cli/default.nix
deleted file mode 100644
index 3939c25b67bf..000000000000
--- a/pkgs/tools/admin/scaleway-cli/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, fetchFromGitHub, buildGoModule }:
-
-buildGoModule rec {
-  pname = "scaleway-cli";
-  version = "2.34.0";
-
-  src = fetchFromGitHub {
-    owner = "scaleway";
-    repo = "scaleway-cli";
-    rev = "v${version}";
-    sha256 = "sha256-Ynhom4WX1ME6/uI0HQ83S1DgLYN1HjUxKk5CUL/Fgzk=";
-  };
-
-  vendorHash = "sha256-FHvppbAAKW2Nf5GKhMWoMuOgqAp6deOSE61hg7dASqo=";
-
-  ldflags = [
-    "-w"
-    "-extldflags"
-    "-static"
-    "-X main.Version=${version}"
-    "-X main.GitCommit=ref/tags/${version}"
-    "-X main.GitBranch=HEAD"
-    "-X main.BuildDate=unknown"
-  ];
-
-  doCheck = true;
-
-  # Some tests require access to scaleway's API, failing when sandboxed
-  preCheck = ''
-    substituteInPlace core/bootstrap_test.go \
-      --replace-warn "TestInterruptError" "SkipInterruptError"
-    substituteInPlace internal/e2e/errors_test.go \
-      --replace-warn "TestStandardErrors" "SkipStandardErrors"
-    substituteInPlace internal/e2e/human_test.go \
-      --replace-warn "TestTestCommand" "SkipTestCommand" \
-      --replace-warn "TestHumanCreate" "SkipHumanCreate" \
-      --replace-warn "TestHumanList" "SkipHumanList" \
-      --replace-warn "TestHumanUpdate" "SkipHumanUpdate" \
-      --replace-warn "TestHumanGet" "SkipHumanGet" \
-      --replace-warn "TestHumanDelete" "SkipHumanDelete"
-    substituteInPlace internal/e2e/sdk_errors_test.go \
-      --replace-warn "TestSdkStandardErrors" "SkipSdkStandardErrors"
-  '';
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/scw --help
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    description = "Interact with Scaleway API from the command line";
-    homepage = "https://github.com/scaleway/scaleway-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ nickhu techknowlogick kashw2 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 584334753fec..5f8b3ffc2685 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34537,8 +34537,6 @@ with pkgs;
 
   scaleft = callPackage ../applications/networking/scaleft { };
 
-  scaleway-cli = callPackage ../tools/admin/scaleway-cli { };
-
   beancount = with python3.pkgs; toPythonApplication beancount;
 
   beancount-black = with python3.pkgs; toPythonApplication beancount-black;
