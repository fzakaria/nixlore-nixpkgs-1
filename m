From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-workflows: rename from argo to align with upstream
Date: Sat, 01 Feb 2025 06:37:02 +0000
Message-ID: <378459.patch.4020fda8d21d@nixpkgs.nixlore.dev>
In-Reply-To: <378459@nixpkgs.nixlore.dev>
References: <378459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378459/commits/4020fda8d21d624298fc9a3f2ef36b43724a2dcf
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argo-workflows/package.nix    | 94 +++++++++++++++++++
 .../ar/argo-workflows/staticfiles.go.mod      |  3 +
 pkgs/by-name/ar/argo/package.nix              | 94 -------------------
 pkgs/by-name/ar/argo/staticfiles.go.mod       |  3 -
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 98 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/ar/argo-workflows/package.nix
 create mode 100644 pkgs/by-name/ar/argo-workflows/staticfiles.go.mod
 delete mode 100644 pkgs/by-name/ar/argo/package.nix
 delete mode 100644 pkgs/by-name/ar/argo/staticfiles.go.mod

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
new file mode 100644
index 000000000000..c74969733c71
--- /dev/null
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -0,0 +1,94 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, pkgsBuildBuild
+}:
+
+let
+  # Argo can package a static server in the CLI using the `staticfiles` go module.
+  # We build the CLI without the static server for simplicity, but the tool is still required for
+  # compilation to succeed.
+  # See: https://github.com/argoproj/argo/blob/d7690e32faf2ac5842468831daf1443283703c25/Makefile#L117
+  staticfiles = pkgsBuildBuild.buildGoModule rec {
+    name = "staticfiles";
+
+    src = fetchFromGitHub {
+      owner = "bouk";
+      repo = "staticfiles";
+      rev = "827d7f6389cd410d0aa3f3d472a4838557bf53dd";
+      hash = "sha256-wchj5KjhTmhc4XVW0sRFCcyx5W9am8TNAIhej3WFWXU=";
+    };
+
+    vendorHash = null;
+
+    excludedPackages = [ "./example" ];
+
+    preBuild = ''
+      cp ${./staticfiles.go.mod} go.mod
+    '';
+
+    ldflags = [ "-s" "-w" ];
+  };
+in
+buildGoModule rec {
+  pname = "argo-workflows";
+  version = "3.6.3";
+
+  src = fetchFromGitHub {
+    owner = "argoproj";
+    repo = "argo";
+    tag = "v${version}";
+    hash = "sha256-FbhF/oPWtcDqukeQf+NjfSCieQmrSTKBn3vbRr9IQIE=";
+  };
+
+  vendorHash = "sha256-uCIdZkoPgppJtrFf7nOVIyEXo1bVILYXNs5LtLLLmsY=";
+
+  doCheck = false;
+
+  subPackages = [
+    "cmd/argo"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  preBuild = ''
+    mkdir -p ui/dist/app
+    echo "Built without static files" > ui/dist/app/index.html
+
+    ${staticfiles}/bin/staticfiles -o server/static/files.go ui/dist/app
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/argoproj/argo-workflows/v3.buildDate=unknown"
+    "-X github.com/argoproj/argo-workflows/v3.gitCommit=${src.rev}"
+    "-X github.com/argoproj/argo-workflows/v3.gitTag=${src.rev}"
+    "-X github.com/argoproj/argo-workflows/v3.gitTreeState=clean"
+    "-X github.com/argoproj/argo-workflows/v3.version=${version}"
+  ];
+
+  postInstall = ''
+    for shell in bash zsh; do
+      ${if (stdenv.buildPlatform == stdenv.hostPlatform)
+        then "$out/bin/argo"
+        else "${pkgsBuildBuild.argo}/bin/argo"
+      } completion $shell > argo.$shell
+      installShellCompletion argo.$shell
+    done
+  '';
+
+  meta = with lib; {
+    description = "Container native workflow engine for Kubernetes";
+    mainProgram = "argo";
+    homepage = "https://github.com/argoproj/argo";
+    changelog = "https://github.com/argoproj/argo-workflows/blob/v${version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ groodt ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ar/argo-workflows/staticfiles.go.mod b/pkgs/by-name/ar/argo-workflows/staticfiles.go.mod
new file mode 100644
index 000000000000..952de850dc72
--- /dev/null
+++ b/pkgs/by-name/ar/argo-workflows/staticfiles.go.mod
@@ -0,0 +1,3 @@
+module bou.ke/staticfiles
+
+go 1.18
diff --git a/pkgs/by-name/ar/argo/package.nix b/pkgs/by-name/ar/argo/package.nix
deleted file mode 100644
index f4a8825b9554..000000000000
--- a/pkgs/by-name/ar/argo/package.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, pkgsBuildBuild
-}:
-
-let
-  # Argo can package a static server in the CLI using the `staticfiles` go module.
-  # We build the CLI without the static server for simplicity, but the tool is still required for
-  # compilation to succeed.
-  # See: https://github.com/argoproj/argo/blob/d7690e32faf2ac5842468831daf1443283703c25/Makefile#L117
-  staticfiles = pkgsBuildBuild.buildGoModule rec {
-    name = "staticfiles";
-
-    src = fetchFromGitHub {
-      owner = "bouk";
-      repo = "staticfiles";
-      rev = "827d7f6389cd410d0aa3f3d472a4838557bf53dd";
-      hash = "sha256-wchj5KjhTmhc4XVW0sRFCcyx5W9am8TNAIhej3WFWXU=";
-    };
-
-    vendorHash = null;
-
-    excludedPackages = [ "./example" ];
-
-    preBuild = ''
-      cp ${./staticfiles.go.mod} go.mod
-    '';
-
-    ldflags = [ "-s" "-w" ];
-  };
-in
-buildGoModule rec {
-  pname = "argo";
-  version = "3.6.3";
-
-  src = fetchFromGitHub {
-    owner = "argoproj";
-    repo = "argo";
-    tag = "v${version}";
-    hash = "sha256-FbhF/oPWtcDqukeQf+NjfSCieQmrSTKBn3vbRr9IQIE=";
-  };
-
-  vendorHash = "sha256-uCIdZkoPgppJtrFf7nOVIyEXo1bVILYXNs5LtLLLmsY=";
-
-  doCheck = false;
-
-  subPackages = [
-    "cmd/argo"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  preBuild = ''
-    mkdir -p ui/dist/app
-    echo "Built without static files" > ui/dist/app/index.html
-
-    ${staticfiles}/bin/staticfiles -o server/static/files.go ui/dist/app
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/argoproj/argo-workflows/v3.buildDate=unknown"
-    "-X github.com/argoproj/argo-workflows/v3.gitCommit=${src.rev}"
-    "-X github.com/argoproj/argo-workflows/v3.gitTag=${src.rev}"
-    "-X github.com/argoproj/argo-workflows/v3.gitTreeState=clean"
-    "-X github.com/argoproj/argo-workflows/v3.version=${version}"
-  ];
-
-  postInstall = ''
-    for shell in bash zsh; do
-      ${if (stdenv.buildPlatform == stdenv.hostPlatform)
-        then "$out/bin/argo"
-        else "${pkgsBuildBuild.argo}/bin/argo"
-      } completion $shell > argo.$shell
-      installShellCompletion argo.$shell
-    done
-  '';
-
-  meta = with lib; {
-    description = "Container native workflow engine for Kubernetes";
-    mainProgram = "argo";
-    homepage = "https://github.com/argoproj/argo";
-    changelog = "https://github.com/argoproj/argo-workflows/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ groodt ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ar/argo/staticfiles.go.mod b/pkgs/by-name/ar/argo/staticfiles.go.mod
deleted file mode 100644
index 952de850dc72..000000000000
--- a/pkgs/by-name/ar/argo/staticfiles.go.mod
+++ /dev/null
@@ -1,3 +0,0 @@
-module bou.ke/staticfiles
-
-go 1.18
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c5cb1be5ddf5..9bb4ecc61dbb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -121,6 +121,7 @@ mapAliases {
   apple-sdk_10_15 = throw "apple-sdk_10_15 was removed as Nixpkgs no longer supports macOS 10.15; see the 25.05 release notes"; # Added 2024-10-27
   appthreat-depscan = dep-scan; # Added 2024-04-10
   arcanist = throw "arcanist was removed as phabricator is not supported and does not accept fixes"; # Added 2024-06-07
+  argo = argo-workflows; # Added 2025-02-01
   aria = aria2; # Added 2024-03-26
   armcord = throw "ArmCord was renamed to legcord by the upstream developers. Action is required to migrate configurations between the two applications. Please see this PR for more details: https://github.com/NixOS/nixpkgs/pull/347971"; # Added 2024-10-11
   aseprite-unfree = aseprite; # Added 2023-08-26
