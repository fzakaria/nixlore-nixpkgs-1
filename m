From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] moving nomad-device-nvidia to by-name
Date: Sun, 14 Apr 2024 19:24:01 +0000
Message-ID: <304098.patch.35a833b21afd@nixpkgs.nixlore.dev>
In-Reply-To: <304098@nixpkgs.nixlore.dev>
References: <304098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304098/commits/35a833b21afdf8ae6c02a2e9a2395e889cd6b7ec
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/nomad-device-nvidia/default.nix   | 26 -------------------
 .../no/nomad-device-nvidia/default.nix        | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
 create mode 100644 pkgs/by-name/no/nomad-device-nvidia/default.nix

diff --git a/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix b/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
deleted file mode 100644
index 06e9a0b2242c..000000000000
--- a/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "nomad-device-nvidia";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "hashicorp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-jWhESp/LrNPhWbmSa5z3hZtqgcm9kStXEqP3Twssd7w=";
-  };
-
-  vendorHash = "sha256-WWgyuqxWJl87nTIAJI1F21rLO+tuzljokqQRrcj9ftc=";
-
-  subPackages = [ "." ];
-
-  meta = with lib; {
-    homepage = "https://github.com/hashicorp/nomad-device-nvidia";
-    description = "Nomad device plugin for Nvidia GPUs";
-    mainProgram = "nomad-device-nvidia";
-    platforms = platforms.linux;
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ samiser ];
-  };
-}
diff --git a/pkgs/by-name/no/nomad-device-nvidia/default.nix b/pkgs/by-name/no/nomad-device-nvidia/default.nix
new file mode 100644
index 000000000000..06e9a0b2242c
--- /dev/null
+++ b/pkgs/by-name/no/nomad-device-nvidia/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "nomad-device-nvidia";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-jWhESp/LrNPhWbmSa5z3hZtqgcm9kStXEqP3Twssd7w=";
+  };
+
+  vendorHash = "sha256-WWgyuqxWJl87nTIAJI1F21rLO+tuzljokqQRrcj9ftc=";
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    homepage = "https://github.com/hashicorp/nomad-device-nvidia";
+    description = "Nomad device plugin for Nvidia GPUs";
+    mainProgram = "nomad-device-nvidia";
+    platforms = platforms.linux;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ samiser ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c97e02ba58a..61f51e907481 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11109,7 +11109,7 @@ with pkgs;
 
   nomad-autoscaler = callPackage ../applications/networking/cluster/nomad-autoscaler { };
 
-  nomad-device-nvidia = callPackage ../applications/networking/cluster/nomad-device-nvidia { };
+  nomad-device-nvidia = callPackage ../by-name/no/nomad-device-nvidia { };
 
   nomad-driver-podman = callPackage ../applications/networking/cluster/nomad-driver-podman { };
 
