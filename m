From: =?utf-8?q?Florent_Ulv=C3=A9?= <florent.ulve@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] move to by name
Date: Thu, 10 Oct 2024 18:45:02 +0000
Message-ID: <347782.patch.22d1ef05ea55@nixpkgs.nixlore.dev>
In-Reply-To: <347782@nixpkgs.nixlore.dev>
References: <347782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347782/commits/22d1ef05ea55f43d0e14f5da7d0e484b694b6aa6
X-GitHub-Login: florentulve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/podlet/default.nix         | 23 -------------------
 pkgs/by-name/po/podlet/package.nix            | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/podlet/default.nix
 create mode 100644 pkgs/by-name/po/podlet/package.nix

diff --git a/pkgs/applications/virtualization/podlet/default.nix b/pkgs/applications/virtualization/podlet/default.nix
deleted file mode 100644
index 51c0983b2f9b..000000000000
--- a/pkgs/applications/virtualization/podlet/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, fetchFromGitHub, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "podlet";
-  version = "v0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "containers";
-    repo = pname;
-    rev = version;
-    hash = "sha256-STkYCaXBoQSmFKpMdsKzqFGXHh9s0jeGi5K2itj8jmc=";
-  };
-
-  cargoHash = "sha256-0V2DTpEjDgo+NQHw1d01g24zi6u1PxS4jB8LPfC6MP0=";
-
-  meta = {
-    description =
-      "Podlet generates Podman Quadlet files from a Podman command, compose file, or existing object.";
-    homepage = "https://github.com/containers/podlet";
-    license = lib.licenses.mpl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/po/podlet/package.nix b/pkgs/by-name/po/podlet/package.nix
new file mode 100644
index 000000000000..51c0983b2f9b
--- /dev/null
+++ b/pkgs/by-name/po/podlet/package.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "podlet";
+  version = "v0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = pname;
+    rev = version;
+    hash = "sha256-STkYCaXBoQSmFKpMdsKzqFGXHh9s0jeGi5K2itj8jmc=";
+  };
+
+  cargoHash = "sha256-0V2DTpEjDgo+NQHw1d01g24zi6u1PxS4jB8LPfC6MP0=";
+
+  meta = {
+    description =
+      "Podlet generates Podman Quadlet files from a Podman command, compose file, or existing object.";
+    homepage = "https://github.com/containers/podlet";
+    license = lib.licenses.mpl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0e081fd18b1..489fe0a38e1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11320,8 +11320,6 @@ with pkgs;
 
   podman-desktop = callPackage ../applications/virtualization/podman-desktop {};
 
-  podlet = callPackage ../applications/virtualization/podlet { };
-
   pods = callPackage ../applications/virtualization/pods { };
 
   pod2mdoc = callPackage ../tools/misc/pod2mdoc { };
