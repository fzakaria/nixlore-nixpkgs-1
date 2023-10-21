From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/statsd: convert to `DynamicUser`
Date: Sat, 21 Oct 2023 01:04:19 +0000
Message-ID: <262426.patch.a8f39478d668@nixpkgs.nixlore.dev>
In-Reply-To: <262426@nixpkgs.nixlore.dev>
References: <262426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262426/commits/a8f39478d6682c9d9ef9faa16ddb82969ebd4469
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                   | 2 +-
 nixos/modules/services/monitoring/statsd.nix | 7 +------
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 5b278b5e8062..7abaa6bbc463 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -106,7 +106,7 @@ in
       iodined = 66;
       #libvirtd = 67; # unused
       graphite = 68;
-      #statsd = 69; # removed 2018-11-14
+      #statsd = 69; # removed 2018-11-14; dynamically allocated as of 2023-10-21
       transmission = 70;
       postgres = 71;
       #vboxusers = 72; # unused
diff --git a/nixos/modules/services/monitoring/statsd.nix b/nixos/modules/services/monitoring/statsd.nix
index bbc1c7146a84..7024c0bb8d65 100644
--- a/nixos/modules/services/monitoring/statsd.nix
+++ b/nixos/modules/services/monitoring/statsd.nix
@@ -125,11 +125,6 @@ in
       message = "Only builtin backends (graphite, console, repeater) or backends enumerated in `pkgs.nodePackages` are allowed!";
     }) cfg.backends;
 
-    users.users.statsd = {
-      uid = config.ids.uids.statsd;
-      description = "Statsd daemon user";
-    };
-
     systemd.services.statsd = {
       description = "Statsd Server";
       wantedBy = [ "multi-user.target" ];
@@ -138,7 +133,7 @@ in
       };
       serviceConfig = {
         ExecStart = "${pkgs.statsd}/bin/statsd ${configFile}";
-        User = "statsd";
+        DynamicUser = true;
       };
     };
 
