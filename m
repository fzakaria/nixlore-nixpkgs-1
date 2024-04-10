From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icecast: xml fix attempting to cocerse null to string
Date: Wed, 10 Apr 2024 05:45:46 +0000
Message-ID: <303027.patch.2f0e2830cd23@nixpkgs.nixlore.dev>
In-Reply-To: <303027@nixpkgs.nixlore.dev>
References: <303027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303027/commits/2f0e2830cd23a44765ff2f6515d707afde485ca8
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/icecast.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/icecast.nix b/nixos/modules/services/audio/icecast.nix
index 63049bd93ab9..5b02250da0cc 100644
--- a/nixos/modules/services/audio/icecast.nix
+++ b/nixos/modules/services/audio/icecast.nix
@@ -6,7 +6,7 @@ let
   cfg = config.services.icecast;
   configFile = pkgs.writeText "icecast.xml" ''
     <icecast>
-      <hostname>${cfg.hostname}</hostname>
+      <hostname>${toString cfg.hostname}</hostname>
 
       <authentication>
         <admin-user>${cfg.admin.user}</admin-user>
