From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nomad-device-nvidia: init at 1.0.0
Date: Sun, 14 Apr 2024 20:47:26 +0000
Message-ID: <304108.patch.9a0ce2fa6b28@nixpkgs.nixlore.dev>
In-Reply-To: <304108@nixpkgs.nixlore.dev>
References: <304108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304108/commits/9a0ce2fa6b28ecbdf788d81a038c3dbc035370c7
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/nomad-device-nvidia/default.nix   | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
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
