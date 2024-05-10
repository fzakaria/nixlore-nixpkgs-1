From: =?utf-8?q?Vili_Sinerv=C3=A4?= <vili.m.sinerva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/libinput: Clarify that accelSpeed does not apply to custom profile
Date: Fri, 10 May 2024 16:24:16 +0000
Message-ID: <310631.patch.e6c1fb2573eb@nixpkgs.nixlore.dev>
In-Reply-To: <310631@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631/commits/e6c1fb2573eb046d7fb4be092249ce7b16d55505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add note to the description of the accelSpeed option to make it clear
that is only applies when flat or adaptive profile is in use.
---
 nixos/modules/services/hardware/libinput.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
index e8d823917503..b9142359e647 100644
--- a/nixos/modules/services/hardware/libinput.nix
+++ b/nixos/modules/services/hardware/libinput.nix
@@ -40,7 +40,10 @@ let cfg = config.services.libinput;
         type = types.nullOr types.str;
         default = null;
         example = "-0.5";
-        description = "Cursor acceleration (how fast speed increases from minSpeed to maxSpeed).";
+        description = ''
+            Cursor acceleration (how fast speed increases from minSpeed to maxSpeed).
+            This only applies to the flat or adaptive profile.
+          '';
       };
 
       accelPointsFallback = mkOption {
