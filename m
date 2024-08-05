From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] Fixed duplicate code from merge
Date: Mon, 05 Aug 2024 04:06:32 +0000
Message-ID: <332392.patch.3d3bdcb92198@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/3d3bdcb92198c7c1990460eccb777a0174b8cfa7
X-GitHub-Login: harrys522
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
