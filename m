From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] nixos/lifecycled: fix lifecycled under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:37 +0000
Message-ID: <282795.patch.102df2872d6b@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/102df2872d6be9d1793127b71343125c560fe4a1
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/lifecycled.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/lifecycled.nix b/nixos/modules/services/misc/lifecycled.nix
index fb5cabb4f038..2e0fdcba1ac3 100644
--- a/nixos/modules/services/misc/lifecycled.nix
+++ b/nixos/modules/services/misc/lifecycled.nix
@@ -153,6 +153,7 @@ in
       systemd.timers.lifecycled-queue-cleaner = {
         description = "Lifecycle Daemon Queue Cleaner Timer";
         wantedBy = [ "timers.target" ];
+        wants = [ "network-online.target" ];
         after = [ "network-online.target" ];
         timerConfig = {
           Unit = "lifecycled-queue-cleaner.service";
