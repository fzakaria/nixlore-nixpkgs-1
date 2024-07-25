From: "Nicolas Gariepy" <ngariepy1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jack: Fix jack-session init script
Date: Thu, 25 Jul 2024 02:14:19 +0000
Message-ID: <329784.patch.5d1063c439fe@nixpkgs.nixlore.dev>
In-Reply-To: <329784@nixpkgs.nixlore.dev>
References: <329784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329784/commits/5d1063c439fe925ea6db0e03557a5a1c7c5da576
X-GitHub-Login: NicGrimpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path of the jack_wait executable in the jack-session script was
not a store path for no apparent reason.
---
 nixos/modules/services/audio/jack.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index a5cb0da29592..196e5b2f5a0a 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -260,7 +260,7 @@ in {
       systemd.services.jack-session = {
         description = "JACK session";
         script = ''
-          jack_wait -w
+          ${pkgs.jack-example-tools}/bin/jack_wait -w
           ${cfg.jackd.session}
           ${lib.optionalString cfg.loopback.enable cfg.loopback.session}
         '';
