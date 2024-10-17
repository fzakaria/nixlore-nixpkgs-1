From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jupyter: set user primary group
Date: Thu, 17 Oct 2024 22:45:37 +0000
Message-ID: <349415.patch.df03b32278b2@nixpkgs.nixlore.dev>
In-Reply-To: <349415@nixpkgs.nixlore.dev>
References: <349415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349415/commits/df03b32278b211d2398c8cb1bc693a70ca8f3d73
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/jupyter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index b3991fa4c268..d9687fdbf713 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -185,7 +185,7 @@ in {
     })
     (lib.mkIf (cfg.enable && (cfg.user == "jupyter")) {
       users.extraUsers.jupyter = {
-        extraGroups = [ cfg.group ];
+        inherit (cfg) group;
         home = "/var/lib/jupyter";
         createHome = true;
         isSystemUser = true;
