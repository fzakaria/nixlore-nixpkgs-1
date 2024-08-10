From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/sx: add package option
Date: Sat, 10 Aug 2024 12:58:34 +0000
Message-ID: <333678.patch.6a18ff90986d@nixpkgs.nixlore.dev>
In-Reply-To: <333678@nixpkgs.nixlore.dev>
References: <333678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333678/commits/6a18ff90986ded8bbc4fb92e39e2001ebed2d4e5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/sx.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/sx.nix b/nixos/modules/services/x11/display-managers/sx.nix
index cd28874f50ba..6a298f4d855b 100644
--- a/nixos/modules/services/x11/display-managers/sx.nix
+++ b/nixos/modules/services/x11/display-managers/sx.nix
@@ -24,11 +24,14 @@ in
           dependency.
         '';
       };
+
+      package = lib.mkPackageOption pkgs "sx" { };
     };
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.sx ];
+    environment.systemPackages = [ cfg.package ];
+
     services.xserver = {
       exportConfiguration = true;
       logFile = lib.mkDefault null;
