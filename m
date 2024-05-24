From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/nvidia: make libXNVCtrl available on nvidia systems
Date: Fri, 24 May 2024 21:57:21 +0000
Message-ID: <314403.patch.799b44b9bcc4@nixpkgs.nixlore.dev>
In-Reply-To: <314403@nixpkgs.nixlore.dev>
References: <314403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314403/commits/799b44b9bcc468cb99555243fa8b0314e2bd9169
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e353b67f667766b1c6489f23c20b920ab0c82f5)
---
 nixos/modules/hardware/video/nvidia.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index c76883b656d4..6042522dcaed 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -287,6 +287,7 @@ in {
         hardware.opengl = {
           extraPackages = [
             nvidia_x11.out
+            nvidia_x11.settings.libXNVCtrl
           ];
           extraPackages32 = [
             nvidia_x11.lib32
