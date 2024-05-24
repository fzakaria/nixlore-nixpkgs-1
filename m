From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/nvidia: make libXNVCtrl available on nvidia systems
Date: Fri, 24 May 2024 21:57:19 +0000
Message-ID: <314402.patch.802e9a1051c3@nixpkgs.nixlore.dev>
In-Reply-To: <314402@nixpkgs.nixlore.dev>
References: <314402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314402/commits/802e9a1051c3a53c82e12309015ee2b88107b678
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e353b67f667766b1c6489f23c20b920ab0c82f5)
---
 nixos/modules/hardware/video/nvidia.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 37d8e53a2e04..626d6ee40abe 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -289,6 +289,7 @@ in {
         hardware.opengl = {
           extraPackages = [
             nvidia_x11.out
+            nvidia_x11.settings.libXNVCtrl
           ];
           extraPackages32 = [
             nvidia_x11.lib32
