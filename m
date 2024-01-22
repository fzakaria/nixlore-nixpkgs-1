From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] nixos/connman: fix service dependencies
Date: Mon, 22 Jan 2024 05:30:46 +0000
Message-ID: <282795.patch.b91485befffa@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/b91485befffa04cfe8e92bfb5945b5beda98f399
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the same dependency structure as networkd upstream.
---
 nixos/modules/services/networking/connman.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index c626945ccd0c..4743ee91567d 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -100,7 +100,13 @@ in {
     systemd.services.connman = {
       description = "Connection service";
       wantedBy = [ "multi-user.target" ];
-      after = [ "syslog.target" ] ++ lib.optional enableIwd "iwd.service";
+
+      # see systemd.special(7): since we are a provider, we pull in
+      # network.target, while ordered before it.
+      before = [ "network.target" "NetworkManager-wait-online.service" ];
+      wants = [ "network.target" ];
+      after = [ "syslog.target" "network-pre.target" ] ++ lib.optional enableIwd "iwd.service";
+
       requires = lib.optional enableIwd "iwd.service";
       serviceConfig = {
         Type = "dbus";
