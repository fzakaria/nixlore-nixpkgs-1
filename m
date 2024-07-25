From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] Fixed duplicate code from merge
Date: Thu, 25 Jul 2024 01:43:17 +0000
Message-ID: <329780.patch.3d3bdcb92198@nixpkgs.nixlore.dev>
In-Reply-To: <329780@nixpkgs.nixlore.dev>
References: <329780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329780/commits/3d3bdcb92198c7c1990460eccb777a0174b8cfa7
X-GitHub-Login: dowdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/packages/iso.nix b/packages/iso.nix
index 79bb60661b7f..233e2b00f456 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -37,7 +37,7 @@ let
       environment = {
         systemPackages = with pkgs; [
           prometheus grafana 
-        ]
+        ];
       };
       networking = {
         hostName = "xnode";
@@ -51,13 +51,6 @@ let
           };
         };
       };
-      services = {
-        openssh = {
-          enable = true;
-          settings.PasswordAuthentication = false;
-          settings.KbdInteractiveAuthentication = false;
-        };
-      };
     };
   };
 in
