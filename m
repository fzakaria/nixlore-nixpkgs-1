From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/64] nixos/octoprint: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:32 +0000
Message-ID: <343796.patch.06936b36c48f@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/06936b36c48ff2ad6a39ffe85113d5292ee90eab
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/octoprint.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
index 42b2926a7a1e..9b573393068a 100644
--- a/nixos/modules/services/misc/octoprint.nix
+++ b/nixos/modules/services/misc/octoprint.nix
@@ -101,12 +101,14 @@ in
       octoprint.gid = config.ids.gids.octoprint;
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
+    systemd.tmpfiles.settings."10-octoprint" = {
+      ${cfg.stateDir}.d = {
+        inherit (cfg) user group;
+      };
       # this will allow octoprint access to raspberry specific hardware to check for throttling
       # read-only will not work: "VCHI initialization failed" error
-      "a /dev/vchiq - - - - u:octoprint:rw"
-    ];
+      "/dev/vchiq".a.argument = "u:octoprint:rw";
+    };
 
     systemd.services.octoprint = {
       description = "OctoPrint, web interface for 3D printers";
