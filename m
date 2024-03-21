From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.jitsi-meet: test updateMucs
Date: Thu, 21 Mar 2024 19:48:14 +0000
Message-ID: <297809.patch.7651bdb40383@nixpkgs.nixlore.dev>
In-Reply-To: <297809@nixpkgs.nixlore.dev>
References: <297809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297809/commits/7651bdb4038389865f6b4aa96a9389104fa5020d
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jitsi-meet.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index fc6654f2c076..fec3bc2b69c6 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -11,7 +11,16 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       services.jitsi-meet = {
         enable = true;
         hostName = "server";
+        updateMucs = { "conference.jitsi.example.com".extraModules = [
+            "lobby_autostart"
+            "muc_mam"
+            "vcard_muc"
+          ];
+        };
       };
+
+      services.prosody.extraPluginPaths = [ "${pkgs.jitsi-prosody-plugins}/lobby_autostart" ];
+
       services.jitsi-videobridge.openFirewall = true;
 
       networking.firewall.allowedTCPPorts = [ 80 443 ];
