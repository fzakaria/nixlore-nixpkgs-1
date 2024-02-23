From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: support dns through systemd-resolved
Date: Fri, 23 Feb 2024 14:52:34 +0000
Message-ID: <290901.patch.66dce47853fc@nixpkgs.nixlore.dev>
In-Reply-To: <290901@nixpkgs.nixlore.dev>
References: <290901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290901/commits/66dce47853fc352f05ee6481c231f79255c88b96
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index ca1cd6ca43af..86366cd81dbd 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -86,14 +86,20 @@ in
             BindPaths =
               optional (cfg.settings ? DataFolder) cfg.settings.DataFolder
               ++ optional (cfg.settings ? CacheFolder) cfg.settings.CacheFolder;
-            BindReadOnlyPaths = [
-              # navidrome uses online services to download additional album metadata / covers
-              "${
-                config.environment.etc."ssl/certs/ca-certificates.crt".source
-              }:/etc/ssl/certs/ca-certificates.crt"
-              builtins.storeDir
-              "/etc"
-            ] ++ optional (cfg.settings ? MusicFolder) cfg.settings.MusicFolder;
+            BindReadOnlyPaths =
+              [
+                # navidrome uses online services to download additional album metadata / covers
+                "${
+                  config.environment.etc."ssl/certs/ca-certificates.crt".source
+                }:/etc/ssl/certs/ca-certificates.crt"
+                builtins.storeDir
+                "/etc"
+              ]
+              ++ optional (cfg.settings ? MusicFolder) cfg.settings.MusicFolder
+              ++ lib.optionals config.services.resolved.enable [
+                "/run/systemd/resolve/stub-resolv.conf"
+                "/run/systemd/resolve/resolv.conf"
+              ];
             CapabilityBoundingSet = "";
             RestrictAddressFamilies = [
               "AF_UNIX"
