From: =?utf-8?q?Vili_Sinerv=C3=A4?= <vili.m.sinerva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/libinput: Allow 'custom' acceleration profile
Date: Fri, 10 May 2024 16:24:14 +0000
Message-ID: <310631.patch.534c7b582955@nixpkgs.nixlore.dev>
In-Reply-To: <310631@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631/commits/534c7b58295525d000f74261eaa9938309e8eaad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an option that works with the NixOS module as-is, but is
being blocked from use by the allowed enum values.
---
 nixos/modules/services/hardware/libinput.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
index b8aa59035d33..28e3ff427721 100644
--- a/nixos/modules/services/hardware/libinput.nix
+++ b/nixos/modules/services/hardware/libinput.nix
@@ -18,18 +18,19 @@ let cfg = config.services.libinput;
       };
 
       accelProfile = mkOption {
-        type = types.enum [ "flat" "adaptive" ];
+        type = types.enum [ "flat" "adaptive" "custom" ];
         default = "adaptive";
         example = "flat";
         description = ''
             Sets the pointer acceleration profile to the given profile.
-            Permitted values are `adaptive`, `flat`.
+            Permitted values are `adaptive`, `flat`, `custom`.
             Not all devices support this option or all profiles.
             If a profile is unsupported, the default profile for this is used.
             `flat`: Pointer motion is accelerated by a constant
             (device-specific) factor, depending on the current speed.
             `adaptive`: Pointer acceleration depends on the input speed.
             This is the default profile for most devices.
+            `custom`: Allows the user to define a custom acceleration function.
           '';
       };
 
