From: "Gerardo Doro" <gerrydoro97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gonic: moving podcast-path from RO to RW
Date: Fri, 14 Feb 2025 13:40:59 +0000
Message-ID: <382049.patch.b0be6e4dd9d4@nixpkgs.nixlore.dev>
In-Reply-To: <382049@nixpkgs.nixlore.dev>
References: <382049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382049/commits/b0be6e4dd9d452dce6acb016b015e92ca712a27b
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/gonic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
index 5f55f776bf8b..130fd3ecdb9a 100644
--- a/nixos/modules/services/audio/gonic.nix
+++ b/nixos/modules/services/audio/gonic.nix
@@ -54,13 +54,13 @@ in
         ReadWritePaths = "";
         BindPaths = [
           cfg.settings.playlists-path
+          cfg.settings.podcast-path
         ];
         BindReadOnlyPaths = [
           # gonic can access scrobbling services
           "-/etc/resolv.conf"
           "-/etc/ssl/certs/ca-certificates.crt"
           builtins.storeDir
-          cfg.settings.podcast-path
         ] ++ cfg.settings.music-path
         ++ lib.optional (cfg.settings.tls-cert != null) cfg.settings.tls-cert
         ++ lib.optional (cfg.settings.tls-key != null) cfg.settings.tls-key;
