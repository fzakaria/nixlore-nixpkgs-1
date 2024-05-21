From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nvidia: enable firmware for new beta driver
Date: Tue, 21 May 2024 17:13:13 +0000
Message-ID: <313440.patch.a4cbb24e1231@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440/commits/a4cbb24e1231908418fefaa520a13b6d557e4d65
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 37d8e53a2e04..4a74dc0b1319 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -534,7 +534,12 @@ in {
 
         services.dbus.packages = lib.optional cfg.dynamicBoost.enable nvidia_x11.bin;
 
-        hardware.firmware = lib.optional cfg.open nvidia_x11.firmware;
+        hardware.firmware =
+          let
+            isOpen = cfg.open;
+            isNewUnfree = lib.versionAtLeast nvidia_x11.version "555";
+          in
+          lib.optional (isOpen || isNewUnfree) nvidia_x11.firmware;
 
         systemd.tmpfiles.rules = [
           # Remove the following log message:
