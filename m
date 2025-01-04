From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] vmware-guest: Don't use lib directly for maintainers
Date: Sat, 04 Jan 2025 00:26:57 +0000
Message-ID: <370761.patch.7d4abac4b50f@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/7d4abac4b50fa60e8239365965723d418b16a63b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vmware-guest.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 5b9f309f153a..74dc7d4156a8 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -8,6 +8,7 @@ let
   inherit (lib)
     getExe'
     literalExpression
+    maintainers
     mkEnableOption
     mkIf
     mkOption
@@ -25,7 +26,7 @@ in
   ];
 
   meta = {
-    maintainers = [ lib.maintainers.kjeremy ];
+    maintainers = [ maintainers.kjeremy ];
   };
 
   options.virtualisation.vmware.guest = {
