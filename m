From: "teldra" <teldra@rotce.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonic: podcast path must not be ro
Date: Wed, 15 Nov 2023 17:57:13 +0000
Message-ID: <267711.patch.4649681f6439@nixpkgs.nixlore.dev>
In-Reply-To: <267711@nixpkgs.nixlore.dev>
References: <267711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267711/commits/4649681f64395b0e1d3bdb08106611f114e9e06b
X-GitHub-Login: teldra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/gonic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
index 66daeb60b503..5fbc465e3921 100644
--- a/nixos/modules/services/audio/gonic.nix
+++ b/nixos/modules/services/audio/gonic.nix
@@ -55,12 +55,12 @@ in
         RuntimeDirectory = "gonic";
         RootDirectory = "/run/gonic";
         ReadWritePaths = "";
+        BindPaths = [ cfg.settings.podcast-path ];
         BindReadOnlyPaths = [
           # gonic can access scrobbling services
           "-/etc/resolv.conf"
           "-/etc/ssl/certs/ca-certificates.crt"
           builtins.storeDir
-          cfg.settings.podcast-path
         ] ++ cfg.settings.music-path
         ++ lib.optional (cfg.settings.tls-cert != null) cfg.settings.tls-cert
         ++ lib.optional (cfg.settings.tls-key != null) cfg.settings.tls-key;
