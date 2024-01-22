From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] nixos/lifecycled: fix service dependencies
Date: Mon, 22 Jan 2024 05:30:38 +0000
Message-ID: <282795.patch.7323136f9713@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/7323136f97130c64e7a1d65ba4aaa55040808138
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lifecycled is a thing that monitors for your server being about to be
killed by The Cloud. It definitely depends on actually having the
network configured, and I don't know why it was depending on
network-online.target; that seems like a bug.
---
 nixos/modules/services/misc/lifecycled.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/lifecycled.nix b/nixos/modules/services/misc/lifecycled.nix
index 2e0fdcba1ac3..c3c67e1d7d67 100644
--- a/nixos/modules/services/misc/lifecycled.nix
+++ b/nixos/modules/services/misc/lifecycled.nix
@@ -135,7 +135,9 @@ in
 
       systemd.packages = [ pkgs.lifecycled ];
       systemd.services.lifecycled = {
-        wantedBy = [ "network-online.target" ];
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
         restartTriggers = [ configFile ];
       };
     })
