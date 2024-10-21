From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/drivers: improve support32Bit description
Date: Mon, 21 Oct 2024 06:59:06 +0000
Message-ID: <350161.patch.2486c71a324f@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/2486c71a324f72264b7cbfa704d9999605dfd476
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/drivers/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/drivers/default.nix b/nixos/modules/hardware/drivers/default.nix
index 04023a0059cc..f777ee5c01b1 100644
--- a/nixos/modules/hardware/drivers/default.nix
+++ b/nixos/modules/hardware/drivers/default.nix
@@ -38,7 +38,9 @@ in
     };
 
     support32Bit =
-      mkEnableOption "32 bit drivers usable by 32 bit applications"
+      mkEnableOption ''
+        On 64-bit systems, whether to also enable 32-bit drivers for use in 32-bit applications such as WINE.
+      ''
       // mkOption { default = false; };
   };
   imports = [
