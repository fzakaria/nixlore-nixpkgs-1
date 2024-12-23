From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librenms: generate i18n files
Date: Mon, 23 Dec 2024 13:38:17 +0000
Message-ID: <367646.patch.0d4fc994169a@nixpkgs.nixlore.dev>
In-Reply-To: <367646@nixpkgs.nixlore.dev>
References: <367646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367646/commits/0d4fc994169a386e661be434c93b83060925f16b
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index beb328aae8b6..09c468fdf892 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -108,6 +108,8 @@ phpPackage.buildComposerProject rec {
 
     wrapProgram $out/daily.sh --prefix PATH : ${phpPackage}/bin
 
+    php $out/artisan vue-i18n:generate --multi-locales --format=umd
+
     rm -rf $out/logs $out/rrd $out/bootstrap/cache $out/storage $out/.env
     ln -s ${logDir} $out/logs
     ln -s ${dataDir}/config.php $out/config.php
