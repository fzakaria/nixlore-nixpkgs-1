From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] nixos/nufetch: changed extraFields back to mkOption rather than mkEnableOption
Date: Wed, 28 May 2025 15:49:00 +0000
Message-ID: <411780.patch.8505b21f6315@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/8505b21f6315413096b62fdc27380c5803963f7c
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nufetch/nufetch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index 910e75ec6c08..53efdcbc24e6 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -110,12 +110,12 @@ in
     birthday = lib.mkEnableOption {
       description = "Enable Neofetch Birthday information display.";
     };
-    extraPrintInfoFields = lib.mkEnableOption {
+    extraPrintInfoFields = lib.mkOption {
       type = types.str;
       default = "";
       description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
     };
-    extraGenericFields = lib.mkEnableOption {
+    extraGenericFields = lib.mkOption {
       type = types.str;
       default = "";
       description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
