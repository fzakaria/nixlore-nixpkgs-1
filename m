From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/pipewire: enforce disabling ALSA when using PW
Date: Fri, 14 Jun 2024 14:47:13 +0000
Message-ID: <319839.patch.153ea1aaf49c@nixpkgs.nixlore.dev>
In-Reply-To: <319839@nixpkgs.nixlore.dev>
References: <319839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319839/commits/153ea1aaf49c344e4ca7358be1d79c543ec94984
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/pipewire/pipewire.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 5c6eba889ebe..48309262f5ca 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -321,6 +321,10 @@ in {
   ###### implementation
   config = mkIf cfg.enable {
     assertions = [
+      {
+        assertion = cfg.audio.enable -> !config.hardware.alsa.enable;
+        message = "PipeWire-based ALSA emulation doesn't use the standalone ALSA service. Set `hardware.alsa.enable` to false";
+      }
       {
         assertion = cfg.audio.enable -> !config.hardware.pulseaudio.enable;
         message = "Using PipeWire as the sound server conflicts with PulseAudio. This option requires `hardware.pulseaudio.enable` to be set to false";
