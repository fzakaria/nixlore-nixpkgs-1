From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/gerrit: Allow specifying the cache directory
Date: Wed, 16 Oct 2024 12:25:03 +0000
Message-ID: <349017.patch.f58a212636be@nixpkgs.nixlore.dev>
In-Reply-To: <349017@nixpkgs.nixlore.dev>
References: <349017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349017/commits/f58a212636bec9cd964c2a0a5548024a1a548226
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 6988aeba2c0c..fe14b4e7854e 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -137,6 +137,14 @@ in
           `nix-shell -p util-linux --run uuidgen`.
         '';
       };
+
+      cacheDir = mkOption {
+        type = types.path;
+        default = "/var/cache/gerrit";
+        description = ''
+          TODO
+        '';
+      };
     };
   };
 
@@ -150,7 +158,7 @@ in
     ];
 
     services.gerrit.settings = {
-      cache.directory = "/var/cache/gerrit";
+      cache.directory = cfg.cacheDir;
       container.heapLimit = cfg.jvmHeapLimit;
       gerrit.basePath = lib.mkDefault "git";
       gerrit.serverId = cfg.serverId;
@@ -214,7 +222,7 @@ in
       ;
 
       serviceConfig = {
-        CacheDirectory = "gerrit";
+        CacheDirectory = mkIf (cfg.cacheDir == "/var/cache/gerrit") "gerrit";
         CacheDirectoryMode = 750;
         DynamicUser = true;
         ExecStart = "${gerrit-cli}/bin/gerrit daemon --console-log";
