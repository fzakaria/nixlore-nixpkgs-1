From: "Bryan Bennett" <Bryan.Bennett@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evremap: Fix key type regex
Date: Mon, 10 Mar 2025 20:36:09 +0000
Message-ID: <388802.patch.60cf5c7188bd@nixpkgs.nixlore.dev>
In-Reply-To: <388802@nixpkgs.nixlore.dev>
References: <388802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388802/commits/60cf5c7188bde7d7a0f0fecdb8f98164dea86d81
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/evremap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
index a82719f89717..ee433aecbf5f 100644
--- a/nixos/modules/services/misc/evremap.nix
+++ b/nixos/modules/services/misc/evremap.nix
@@ -10,7 +10,7 @@ let
   settings = lib.attrsets.filterAttrs (n: v: v != null) cfg.settings;
   configFile = format.generate "evremap.toml" settings;
 
-  key = lib.types.strMatching "(BTN|KEY)_[[:upper:]]+" // {
+  key = lib.types.strMatching "(BTN|KEY)_[[:upper:][:digit:]_]+" // {
     description = "key ID prefixed with BTN_ or KEY_";
   };
 
