From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mods: unbreak, modernize
Date: Wed, 22 May 2024 21:55:39 +0000
Message-ID: <313795.patch.e258e5a92f5b@nixpkgs.nixlore.dev>
In-Reply-To: <313795@nixpkgs.nixlore.dev>
References: <313795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313795/commits/e258e5a92f5bf7398c8301244df0d4da3f38db10
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were two tests that required internet access, and so we just skip
them. Also moved to `pkgs/by-name` and reformatted with
`nixfmt-rfc-style`.

(cherry picked from commit caf25eb5236f0ba41d2efa33cda601aa9f0530ed)
---
 pkgs/by-name/mo/mods/package.nix | 51 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/mods/default.nix | 43 ---------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 51 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/mo/mods/package.nix
 delete mode 100644 pkgs/tools/misc/mods/default.nix

diff --git a/pkgs/by-name/mo/mods/package.nix b/pkgs/by-name/mo/mods/package.nix
new file mode 100644
index 000000000000..a653fb3de0c4
--- /dev/null
+++ b/pkgs/by-name/mo/mods/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  mods,
+}:
+
+buildGoModule rec {
+  pname = "mods";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "charmbracelet";
+    repo = "mods";
+    rev = "v${version}";
+    hash = "sha256-9sr6R7Keg9NQQapZKnjfrMOJilQEYCs8AS04TuNWQ68=";
+  };
+
+  vendorHash = "sha256-BL5bxyeVkcm7GO1Kzk9d/hj2wY50UhauEFq9YQ/JbCE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.Version=${version}"
+  ];
+
+  # These tests require internet access.
+  checkFlags = [ "-skip=^TestLoad/http_url$|^TestLoad/https_url$" ];
+
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = ".(rc|beta).*";
+    };
+
+    tests.version = testers.testVersion {
+      package = mods;
+      command = "HOME=$(mktemp -d) mods -v";
+    };
+  };
+
+  meta = with lib; {
+    description = "AI on the command line";
+    homepage = "https://github.com/charmbracelet/mods";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "mods";
+  };
+}
diff --git a/pkgs/tools/misc/mods/default.nix b/pkgs/tools/misc/mods/default.nix
deleted file mode 100644
index 331992986264..000000000000
--- a/pkgs/tools/misc/mods/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, gitUpdater
-, testers
-, mods
-}:
-
-buildGoModule rec {
-  pname = "mods";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "charmbracelet";
-    repo = "mods";
-    rev = "v${version}";
-    hash = "sha256-9sr6R7Keg9NQQapZKnjfrMOJilQEYCs8AS04TuNWQ68=";
-  };
-
-  vendorHash = "sha256-BL5bxyeVkcm7GO1Kzk9d/hj2wY50UhauEFq9YQ/JbCE=";
-
-  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
-
-  passthru = {
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-      ignoredVersions = ".(rc|beta).*";
-    };
-
-    tests.version = testers.testVersion {
-      package = mods;
-      command = "HOME=$(mktemp -d) mods -v";
-    };
-  };
-
-  meta = with lib; {
-    description = "AI on the command line";
-    homepage = "https://github.com/charmbracelet/mods";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dit7ya ];
-    mainProgram = "mods";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45af97efef2e..dabc04b68d9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1067,8 +1067,6 @@ with pkgs;
 
   mod = callPackage ../development/tools/mod { };
 
-  mods = callPackage ../tools/misc/mods { };
-
   mongosh = callPackage ../development/tools/mongosh { };
 
   mya = callPackage ../applications/misc/mya { };
