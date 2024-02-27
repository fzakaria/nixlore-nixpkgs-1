From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: drop !UNAVAIL=return
Date: Tue, 27 Feb 2024 12:45:09 +0000
Message-ID: <291821.patch.54f5327c7b32@nixpkgs.nixlore.dev>
In-Reply-To: <291821@nixpkgs.nixlore.dev>
References: <291821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291821/commits/54f5327c7b323a52609401535234e32342c433d1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/systemd/systemd/issues/21123#issuecomment-1862931953
---
 nixos/modules/system/boot/resolved.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index c42c88163c56..f0552f4cda66 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -141,7 +141,7 @@ in
     # add resolve to nss hosts database if enabled and nscd enabled
     # system.nssModules is configured in nixos/modules/system/boot/systemd.nix
     # added with order 501 to allow modules to go before with mkBefore
-    system.nssDatabases.hosts = (mkOrder 501 ["resolve [!UNAVAIL=return]"]);
+    system.nssDatabases.hosts = (mkOrder 501 ["resolve"]);
 
     systemd.additionalUpstreamSystemUnits = [
       "systemd-resolved.service"
