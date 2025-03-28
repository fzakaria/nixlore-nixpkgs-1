From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] wrap whole config inside lib.mkIf followed by cfg.enable
Date: Fri, 28 Mar 2025 15:17:09 +0000
Message-ID: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028/commits/c607c80daea83a5f71189dee26275751ae5eb2ec
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 6a17b854cade..e1af2a163ab3 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -217,11 +217,11 @@ in
 
   ###### implementation
 
-  config = {
+  config = lib.mkIf cfg.enable {
     environment = {
-      etc = lib.mkIf cfg.enable selectedBrowserConfig;
+      etc = selectedBrowserConfig;
 
-      systemPackages = lib.mkIf (cfg.enable && cfg.package != null) [ cfg.package ];
+      systemPackages = lib.optionals (cfg.package != null) [ cfg.package ];
     };
   };
 }
