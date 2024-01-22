From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] nixos/tts: fix tts under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:28 +0000
Message-ID: <282795.patch.bfa13cccbb34@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/bfa13cccbb3448736a7f5c74edceb81d6d4d7eac
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/tts.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/tts.nix b/nixos/modules/services/audio/tts.nix
index 0d93224ec030..c9ad5c06c0e2 100644
--- a/nixos/modules/services/audio/tts.nix
+++ b/nixos/modules/services/audio/tts.nix
@@ -87,6 +87,7 @@ in
     systemd.services = mapAttrs' (server: options:
       nameValuePair "tts-${server}" {
         description = "Coqui TTS server instance ${server}";
+        wants = [ "network-online.target" ];
         after = [
           "network-online.target"
         ];
