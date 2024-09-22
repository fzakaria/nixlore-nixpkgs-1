From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/64] nixos/jitsi-meet: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:44 +0000
Message-ID: <343796.patch.868d8e38f774@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/868d8e38f7749a70a8d76189d93bc740a76f3a1d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/jitsi-meet.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 39aa7379c0ed..bdaf3aeca659 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -389,9 +389,11 @@ in
     };
 
     users.groups.jitsi-meet = { };
-    systemd.tmpfiles.rules = [
-      "d '/var/lib/jitsi-meet' 0750 root jitsi-meet - -"
-    ];
+    systemd.tmpfiles.settings."10-jitsi-meet"."/var/lib/jitsi-meet".d = {
+      user = "root";
+      group = "jitsi-meet";
+      mode = "0750";
+    };
 
     systemd.services.jitsi-meet-init-secrets = {
       wantedBy = [ "multi-user.target" ];
