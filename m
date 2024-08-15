From: "rw" <rw@jjk.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add package option to metabase
Date: Thu, 15 Aug 2024 08:02:25 +0000
Message-ID: <334804.patch.5bfaebde4f2a@nixpkgs.nixlore.dev>
In-Reply-To: <334804@nixpkgs.nixlore.dev>
References: <334804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334804/commits/5bfaebde4f2ac8b10e2f506d79cc410b45c8191f
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/metabase.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
index eebe582548a5..aa8e4af99bc5 100644
--- a/nixos/modules/services/misc/metabase.nix
+++ b/nixos/modules/services/misc/metabase.nix
@@ -15,6 +15,8 @@ in {
     services.metabase = {
       enable = mkEnableOption "Metabase service";
 
+      package = lib.mkPackageOption pkgs "metabase" { };
+
       listen = {
         ip = mkOption {
           type = types.str;
@@ -92,7 +94,7 @@ in {
       serviceConfig = {
         DynamicUser = true;
         StateDirectory = baseNameOf dataDir;
-        ExecStart = "${pkgs.metabase}/bin/metabase";
+        ExecStart = "${cfg.package}/bin/metabase";
       };
     };
 
