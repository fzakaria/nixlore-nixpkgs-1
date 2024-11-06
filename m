From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duplicacy: move to by-name
Date: Wed, 06 Nov 2024 02:55:54 +0000
Message-ID: <353949.patch.a3b4f5ea491e@nixpkgs.nixlore.dev>
In-Reply-To: <353949@nixpkgs.nixlore.dev>
References: <353949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353949/commits/a3b4f5ea491e0879b8f38ccc5f20fded2e28f84d
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicacy/package.nix   | 25 +++++++++++++++++++++++++
 pkgs/tools/backup/duplicacy/default.nix | 25 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/du/duplicacy/package.nix
 delete mode 100644 pkgs/tools/backup/duplicacy/default.nix

diff --git a/pkgs/by-name/du/duplicacy/package.nix b/pkgs/by-name/du/duplicacy/package.nix
new file mode 100644
index 000000000000..3d818f8d9006
--- /dev/null
+++ b/pkgs/by-name/du/duplicacy/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "duplicacy";
+  version = "3.2.3";
+
+  src = fetchFromGitHub {
+    owner = "gilbertchen";
+    repo = "duplicacy";
+    rev = "v${version}";
+    hash = "sha256-7LflTRBB4JG84QM46wvSJrP4o3CHV4gnR24RJgDSlDg=";
+  };
+
+  vendorHash = "sha256-4M/V4vP9XwHBkZ6UwsAxZ81YAzP4inuNC5yI+5ygQsA=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://duplicacy.com";
+    description = "New generation cloud backup tool";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = lib.licenses.unfree;
+    maintainers = with maintainers; [ ffinkdevs devusb ];
+  };
+}
diff --git a/pkgs/tools/backup/duplicacy/default.nix b/pkgs/tools/backup/duplicacy/default.nix
deleted file mode 100644
index 3d818f8d9006..000000000000
--- a/pkgs/tools/backup/duplicacy/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "duplicacy";
-  version = "3.2.3";
-
-  src = fetchFromGitHub {
-    owner = "gilbertchen";
-    repo = "duplicacy";
-    rev = "v${version}";
-    hash = "sha256-7LflTRBB4JG84QM46wvSJrP4o3CHV4gnR24RJgDSlDg=";
-  };
-
-  vendorHash = "sha256-4M/V4vP9XwHBkZ6UwsAxZ81YAzP4inuNC5yI+5ygQsA=";
-
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://duplicacy.com";
-    description = "New generation cloud backup tool";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = lib.licenses.unfree;
-    maintainers = with maintainers; [ ffinkdevs devusb ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa3c31089af6..21a9bb4137f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7033,8 +7033,6 @@ with pkgs;
 
   dupe-krill = callPackage ../tools/filesystems/dupe-krill { };
 
-  duplicacy = callPackage ../tools/backup/duplicacy { };
-
   duplicity = callPackage ../tools/backup/duplicity { };
 
   duply = callPackage ../tools/backup/duply { };
