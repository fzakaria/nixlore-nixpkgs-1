From: =?utf-8?q?Jozef_Holl=C3=BD?= <1708197+j2ghz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix: use lib.mkPackageOption
Date: Sat, 06 Apr 2024 22:33:57 +0000
Message-ID: <302204.patch.be978743512b@nixpkgs.nixlore.dev>
In-Reply-To: <302204@nixpkgs.nixlore.dev>
References: <302204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302204/commits/be978743512b3c1e7ac995cbad64cc634cd72d03
X-GitHub-Login: j2ghz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index ce2678913f72..4738baf6d3e5 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -23,7 +23,7 @@ in
     services.nzbget = {
       enable = lib.mkEnableOption "NZBGet, for downloading files from news servers";
 
-      package = mkPackageOption pkgs "nzbget" { };
+      package = lib.mkPackageOption pkgs "nzbget" { };
 
       user = lib.mkOption {
         type = lib.types.str;
