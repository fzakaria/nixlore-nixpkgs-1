From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] infracost: moved to by-name
Date: Sun, 04 Aug 2024 06:10:56 +0000
Message-ID: <332171.patch.66ae511fb5b9@nixpkgs.nixlore.dev>
In-Reply-To: <332171@nixpkgs.nixlore.dev>
References: <332171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332171/commits/66ae511fb5b9c9bf00f2f8c93f3582de13dc23c1
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infracost/package.nix | 68 +++++++++++++++++++++++++++
 pkgs/tools/misc/infracost/default.nix | 68 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/in/infracost/package.nix
 delete mode 100644 pkgs/tools/misc/infracost/default.nix

diff --git a/pkgs/by-name/in/infracost/package.nix b/pkgs/by-name/in/infracost/package.nix
new file mode 100644
index 000000000000..58842ba6b55d
--- /dev/null
+++ b/pkgs/by-name/in/infracost/package.nix
@@ -0,0 +1,68 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "infracost";
+  version = "0.10.38";
+
+  src = fetchFromGitHub {
+    owner = "infracost";
+    rev = "v${version}";
+    repo = "infracost";
+    sha256 = "sha256-cnZ7ASYm1IhlqskWMEWzaAG6XKEex7P3akjmYUjHSzc=";
+  };
+  vendorHash = "sha256-bLSj4/+7h0uHdR956VL4iLqRddKV5Ac+FIL1zJxPCW8=";
+
+  ldflags = [ "-s" "-w" "-X github.com/infracost/infracost/internal/version.Version=v${version}" ];
+
+  subPackages = [ "cmd/infracost" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  preCheck = ''
+    # Feed in all tests for testing
+    # This is because subPackages above limits what is built to just what we
+    # want but also limits the tests
+    unset subPackages
+
+    # remove tests that require networking
+    rm cmd/infracost/{breakdown,comment,diff,hcl,run,upload}_test.go
+    rm cmd/infracost/comment_{azure_repos,bitbucket,github,gitlab}_test.go
+  '';
+
+  checkFlags = [
+    "-short"
+  ];
+
+  postInstall = ''
+    export INFRACOST_SKIP_UPDATE_CHECK=true
+    installShellCompletion --cmd infracost \
+      --bash <($out/bin/infracost completion --shell bash) \
+      --fish <($out/bin/infracost completion --shell fish) \
+      --zsh <($out/bin/infracost completion --shell zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export INFRACOST_SKIP_UPDATE_CHECK=true
+    $out/bin/infracost --help
+    $out/bin/infracost --version | grep "v${version}"
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://infracost.io";
+    changelog = "https://github.com/infracost/infracost/releases/tag/v${version}";
+    description = "Cloud cost estimates for Terraform in your CLI and pull requests";
+    longDescription = ''
+      Infracost shows hourly and monthly cost estimates for a Terraform project.
+      This helps developers, DevOps et al. quickly see the cost breakdown and
+      compare different deployment options upfront.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ davegallant jk kashw2 ];
+    mainProgram = "infracost";
+  };
+}
diff --git a/pkgs/tools/misc/infracost/default.nix b/pkgs/tools/misc/infracost/default.nix
deleted file mode 100644
index 58842ba6b55d..000000000000
--- a/pkgs/tools/misc/infracost/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
-
-buildGoModule rec {
-  pname = "infracost";
-  version = "0.10.38";
-
-  src = fetchFromGitHub {
-    owner = "infracost";
-    rev = "v${version}";
-    repo = "infracost";
-    sha256 = "sha256-cnZ7ASYm1IhlqskWMEWzaAG6XKEex7P3akjmYUjHSzc=";
-  };
-  vendorHash = "sha256-bLSj4/+7h0uHdR956VL4iLqRddKV5Ac+FIL1zJxPCW8=";
-
-  ldflags = [ "-s" "-w" "-X github.com/infracost/infracost/internal/version.Version=v${version}" ];
-
-  subPackages = [ "cmd/infracost" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  preCheck = ''
-    # Feed in all tests for testing
-    # This is because subPackages above limits what is built to just what we
-    # want but also limits the tests
-    unset subPackages
-
-    # remove tests that require networking
-    rm cmd/infracost/{breakdown,comment,diff,hcl,run,upload}_test.go
-    rm cmd/infracost/comment_{azure_repos,bitbucket,github,gitlab}_test.go
-  '';
-
-  checkFlags = [
-    "-short"
-  ];
-
-  postInstall = ''
-    export INFRACOST_SKIP_UPDATE_CHECK=true
-    installShellCompletion --cmd infracost \
-      --bash <($out/bin/infracost completion --shell bash) \
-      --fish <($out/bin/infracost completion --shell fish) \
-      --zsh <($out/bin/infracost completion --shell zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    export INFRACOST_SKIP_UPDATE_CHECK=true
-    $out/bin/infracost --help
-    $out/bin/infracost --version | grep "v${version}"
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://infracost.io";
-    changelog = "https://github.com/infracost/infracost/releases/tag/v${version}";
-    description = "Cloud cost estimates for Terraform in your CLI and pull requests";
-    longDescription = ''
-      Infracost shows hourly and monthly cost estimates for a Terraform project.
-      This helps developers, DevOps et al. quickly see the cost breakdown and
-      compare different deployment options upfront.
-    '';
-    license = licenses.asl20;
-    maintainers = with maintainers; [ davegallant jk kashw2 ];
-    mainProgram = "infracost";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7adc76055ac..692e1b503513 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16868,8 +16868,6 @@ with pkgs;
 
   inav-blackbox-tools = callPackage ../tools/misc/inav-blackbox-tools { };
 
-  infracost = callPackage ../tools/misc/infracost { };
-
   msp430GccSupport = callPackage ../development/misc/msp430/gcc-support.nix { };
 
   msp430Newlib = callPackage ../development/misc/msp430/newlib.nix { };
