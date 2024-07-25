From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/35] confd: move to by-name
Date: Thu, 25 Jul 2024 20:39:47 +0000
Message-ID: <329997.patch.feb8a6f0517d@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/feb8a6f0517dab497934ac029475d4191735467e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confd/package.nix   | 28 ++++++++++++++++++++++++++++
 pkgs/tools/system/confd/default.nix | 28 ----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/co/confd/package.nix
 delete mode 100644 pkgs/tools/system/confd/default.nix

diff --git a/pkgs/by-name/co/confd/package.nix b/pkgs/by-name/co/confd/package.nix
new file mode 100644
index 000000000000..5d4ebbed7d74
--- /dev/null
+++ b/pkgs/by-name/co/confd/package.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule {
+  pname = "confd";
+  version = "0.16-unstable-2023-12-09";
+
+
+  src = fetchFromGitHub {
+    owner = "kelseyhightower";
+    repo = "confd";
+    rev = "919444eb6cf721d198b2bb18581d0f0b3734d107";
+    hash = "sha256-/HlL+vxERSOUKIxdtlZDZrpYjGXon3KMwoYUcp8iOug=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "." ];
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = {
+    description = "Manage local application configuration files using templates and data from etcd or consul";
+    homepage = "https://github.com/kelseyhightower/confd";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.zimbatm ];
+    mainProgram = "confd";
+  };
+}
diff --git a/pkgs/tools/system/confd/default.nix b/pkgs/tools/system/confd/default.nix
deleted file mode 100644
index 5d4ebbed7d74..000000000000
--- a/pkgs/tools/system/confd/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule {
-  pname = "confd";
-  version = "0.16-unstable-2023-12-09";
-
-
-  src = fetchFromGitHub {
-    owner = "kelseyhightower";
-    repo = "confd";
-    rev = "919444eb6cf721d198b2bb18581d0f0b3734d107";
-    hash = "sha256-/HlL+vxERSOUKIxdtlZDZrpYjGXon3KMwoYUcp8iOug=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [ "." ];
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = {
-    description = "Manage local application configuration files using templates and data from etcd or consul";
-    homepage = "https://github.com/kelseyhightower/confd";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.zimbatm ];
-    mainProgram = "confd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bb2f69881c2..9701cc5e7951 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35594,8 +35594,6 @@ with pkgs;
 
   conceal = callPackage ../applications/misc/conceal { };
 
-  confd = callPackage ../tools/system/confd { };
-
   conmon = callPackage ../applications/virtualization/conmon { };
 
   conmon-rs = callPackage ../applications/virtualization/conmon-rs { };
