From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/webdav: add package option
Date: Sun, 19 Jan 2025 18:41:19 +0000
Message-ID: <375129.patch.83e55ef36bbe@nixpkgs.nixlore.dev>
In-Reply-To: <375129@nixpkgs.nixlore.dev>
References: <375129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375129/commits/83e55ef36bbef061bf30da830703cfa19022be30
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/webdav.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
index d0ae780a3aec..656f9c779e90 100644
--- a/nixos/modules/services/network-filesystems/webdav.nix
+++ b/nixos/modules/services/network-filesystems/webdav.nix
@@ -13,6 +13,8 @@ in
     services.webdav = {
       enable = lib.mkEnableOption "WebDAV server";
 
+      package = lib.mkPackageOption pkgs "webdav" { };
+
       user = lib.mkOption {
         type = lib.types.str;
         default = "webdav";
@@ -95,7 +97,7 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.webdav}/bin/webdav -c ${cfg.configFile}";
+        ExecStart = "${lib.getExe cfg.package} -c ${cfg.configFile}";
         Restart = "on-failure";
         User = cfg.user;
         Group = cfg.group;
