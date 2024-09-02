From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/cinnamon: switch to Orca module
Date: Mon, 02 Sep 2024 17:51:42 +0000
Message-ID: <339069.patch.029879164de6@nixpkgs.nixlore.dev>
In-Reply-To: <339069@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069/commits/029879164de6cf6e6517a5fbb9ed6f16df1c9cfe
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 33373c18a4e9..cd5c9e1c948f 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -172,7 +172,6 @@ in
       ] ++ utils.removePackagesByName [
         # accessibility
         onboard
-        orca
 
         # theme
         sound-theme-freedesktop
@@ -199,6 +198,8 @@ in
         })
       ];
 
+      services.orca.enable = mkDefault (notExcluded pkgs.orca);
+
       xdg.portal.configPackages = mkDefault [ pkgs.cinnamon-common ];
 
       # Override GSettings schemas
