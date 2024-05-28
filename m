From: "Sam Grimee" <sgrimee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] librenms: remove lnms file ownership check
Date: Tue, 28 May 2024 16:15:39 +0000
Message-ID: <315390.patch.a1e97465bcc0@nixpkgs.nixlore.dev>
In-Reply-To: <315390@nixpkgs.nixlore.dev>
References: <315390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315390/commits/a1e97465bcc06e2f8176c74f840725c41e8f0cd2
X-GitHub-Login: sgrimee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes issue #322344
---
 pkgs/servers/monitoring/librenms/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/librenms/default.nix b/pkgs/servers/monitoring/librenms/default.nix
index 4ba6a97b6c38..9405bc54b4dc 100644
--- a/pkgs/servers/monitoring/librenms/default.nix
+++ b/pkgs/servers/monitoring/librenms/default.nix
@@ -98,6 +98,8 @@ in phpPackage.buildComposerProject rec {
     substituteInPlace $out/LibreNMS/__init__.py --replace '"/usr/bin/env", "php"' '"${phpPackage}/bin/php"'
     substituteInPlace $out/snmp-scan.py --replace '"/usr/bin/env", "php"' '"${phpPackage}/bin/php"'
 
+    substituteInPlace $out/lnms --replace '\App\Checks::runningUser();' '//\App\Checks::runningUser(); //removed as nix forces ownership to root'
+
     wrapProgram $out/daily.sh --prefix PATH : ${phpPackage}/bin
 
     rm -rf $out/logs $out/rrd $out/bootstrap/cache $out/storage $out/.env
