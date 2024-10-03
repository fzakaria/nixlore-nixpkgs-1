From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gotools: move to pkgs/by-name
Date: Thu, 03 Oct 2024 01:29:43 +0000
Message-ID: <346041.patch.b6e2e8f2fcf5@nixpkgs.nixlore.dev>
In-Reply-To: <346041@nixpkgs.nixlore.dev>
References: <346041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346041/commits/b6e2e8f2fcf5983c06a7d9b8db4cb3557cc2d145
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotools/package.nix          | 41 ++++++++++++++++++++
 pkgs/by-name/go/gotools/setup-hook.sh        |  1 +
 pkgs/development/tools/gotools/default.nix   | 41 --------------------
 pkgs/development/tools/gotools/setup-hook.sh |  1 -
 pkgs/top-level/all-packages.nix              |  2 -
 5 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/go/gotools/package.nix
 create mode 100644 pkgs/by-name/go/gotools/setup-hook.sh
 delete mode 100644 pkgs/development/tools/gotools/default.nix
 delete mode 100644 pkgs/development/tools/gotools/setup-hook.sh

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
new file mode 100644
index 000000000000..84386b0bc0be
--- /dev/null
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -0,0 +1,41 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "gotools";
+  version = "0.25.0";
+
+  # using GitHub instead of https://go.googlesource.com/tools because Gitiles UI is to basic to browse
+  src = fetchFromGitHub {
+    owner = "golang";
+    repo = "tools";
+    rev = "v${version}";
+    hash = "sha256-iM6mGIQF+TOo1iV8hH9/4iOPdNiS9ymPmhslhDVnIIs=";
+  };
+
+  postPatch = ''
+    # The gopls folder contains a Go submodule which causes a build failure
+    # and lives in its own package named gopls.
+    rm -r gopls
+  '';
+
+  vendorHash = "sha256-9NSgtranuyRqtBq1oEnHCPIDFOIUJdVh5W/JufqN2Ko=";
+
+  doCheck = false;
+
+  # Set GOTOOLDIR for derivations adding this to buildInputs
+  postInstall = ''
+    mkdir -p $out/nix-support
+    substitute ${./setup-hook.sh} $out/nix-support/setup-hook \
+      --subst-var-by bin $out
+  '';
+
+  meta = with lib; {
+    description = "Additional tools for Go development";
+    longDescription = ''
+      This package contains tools like: godoc, goimports, callgraph, digraph, stringer or toolstash.
+    '';
+    homepage = "https://go.googlesource.com/tools";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/by-name/go/gotools/setup-hook.sh b/pkgs/by-name/go/gotools/setup-hook.sh
new file mode 100644
index 000000000000..e354e50c35aa
--- /dev/null
+++ b/pkgs/by-name/go/gotools/setup-hook.sh
@@ -0,0 +1 @@
+export GOTOOLDIR=@bin@/bin
diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
deleted file mode 100644
index 84386b0bc0be..000000000000
--- a/pkgs/development/tools/gotools/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "gotools";
-  version = "0.25.0";
-
-  # using GitHub instead of https://go.googlesource.com/tools because Gitiles UI is to basic to browse
-  src = fetchFromGitHub {
-    owner = "golang";
-    repo = "tools";
-    rev = "v${version}";
-    hash = "sha256-iM6mGIQF+TOo1iV8hH9/4iOPdNiS9ymPmhslhDVnIIs=";
-  };
-
-  postPatch = ''
-    # The gopls folder contains a Go submodule which causes a build failure
-    # and lives in its own package named gopls.
-    rm -r gopls
-  '';
-
-  vendorHash = "sha256-9NSgtranuyRqtBq1oEnHCPIDFOIUJdVh5W/JufqN2Ko=";
-
-  doCheck = false;
-
-  # Set GOTOOLDIR for derivations adding this to buildInputs
-  postInstall = ''
-    mkdir -p $out/nix-support
-    substitute ${./setup-hook.sh} $out/nix-support/setup-hook \
-      --subst-var-by bin $out
-  '';
-
-  meta = with lib; {
-    description = "Additional tools for Go development";
-    longDescription = ''
-      This package contains tools like: godoc, goimports, callgraph, digraph, stringer or toolstash.
-    '';
-    homepage = "https://go.googlesource.com/tools";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/development/tools/gotools/setup-hook.sh b/pkgs/development/tools/gotools/setup-hook.sh
deleted file mode 100644
index e354e50c35aa..000000000000
--- a/pkgs/development/tools/gotools/setup-hook.sh
+++ /dev/null
@@ -1 +0,0 @@
-export GOTOOLDIR=@bin@/bin
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 119a484eaadb..8444260e6fe8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26359,8 +26359,6 @@ with pkgs;
 
   gotestfmt = callPackage ../development/tools/gotestfmt { };
 
-  gotools = callPackage ../development/tools/gotools { };
-
   gotop = callPackage ../tools/system/gotop {
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
