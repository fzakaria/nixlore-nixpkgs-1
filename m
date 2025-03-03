From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fix: use automatically generated uid/gid
Date: Mon, 03 Mar 2025 23:53:57 +0000
Message-ID: <386878.patch.9d15e87f9b22@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/9d15e87f9b225d065341441df6bda26eb46c76c2
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                  | 4 ++--
 nixos/modules/services/security/openbao.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 3246d76c017e..fcdffc520967 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -155,7 +155,7 @@ in
       #btsync = 113; # unused
       #minecraft = 114; #dynamically allocated as of 2021-09-03
       vault = 115;
-      openbao = 116;
+      # rippled = 116; #dynamically allocated as of 2021-09-18
       murmur = 117;
       foundationdb = 118;
       newrelic = 119;
@@ -495,7 +495,7 @@ in
       #btsync = 113; # unused
       #minecraft = 114; # unused
       vault = 115;
-      openbao = 116;
+      #ripped = 116; # unused
       murmur = 117;
       foundationdb = 118;
       newrelic = 119;
diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
index b8bc212c8332..caa077009ef2 100644
--- a/nixos/modules/services/security/openbao.nix
+++ b/nixos/modules/services/security/openbao.nix
@@ -211,10 +211,10 @@ in
     users.users.openbao = {
       name = "openbao";
       group = "openbao";
-      uid = config.ids.uids.openbao;
+      isSystemUser = true;
       description = "OpenBao daemon user";
     };
-    users.groups.openbao.gid = config.ids.gids.openbao;
+    users.groups.openbao = { };
 
     systemd.tmpfiles.rules = lib.optional (
       cfg.storagePath != null
