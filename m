From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nomad-device-nvidia: init at 1.0.0
Date: Sun, 14 Apr 2024 19:24:00 +0000
Message-ID: <304098.patch.921f53f13d44@nixpkgs.nixlore.dev>
In-Reply-To: <304098@nixpkgs.nixlore.dev>
References: <304098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304098/commits/921f53f13d4468c53b62869ee23e8009362f0a8f
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/nomad-device-nvidia/default.nix   | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix

diff --git a/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix b/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
new file mode 100644
index 000000000000..06e9a0b2242c
--- /dev/null
+++ b/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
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
index 8cc63ee912fa..1c97e02ba58a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11109,6 +11109,8 @@ with pkgs;
 
   nomad-autoscaler = callPackage ../applications/networking/cluster/nomad-autoscaler { };
 
+  nomad-device-nvidia = callPackage ../applications/networking/cluster/nomad-device-nvidia { };
+
   nomad-driver-podman = callPackage ../applications/networking/cluster/nomad-driver-podman { };
 
   nomad-pack = callPackage ../applications/networking/cluster/nomad-pack { };
