From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] virtualbox guest module: `draganddrop` became `dragAndDrop`
Date: Thu, 06 Jun 2024 13:44:53 +0000
Message-ID: <317756.patch.9a92d7ed0363@nixpkgs.nixlore.dev>
In-Reply-To: <317756@nixpkgs.nixlore.dev>
References: <317756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317756/commits/9a92d7ed03638414ac3920dac0365cc006d80e28
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `draganddrop` option to the `virtualbox.guest` module was
renamed in 61c1d28. This adds a `mkRenamedOptionModule` to make
the migration more user-friendly.
---
 nixos/modules/virtualisation/virtualbox-guest.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index aadd04f28d48..69ea8f24c3d0 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -32,6 +32,12 @@ let
 in
 {
   ###### interface
+  imports = [
+    (mkRenamedOptionModule
+      [ "virtualisation" "virtualbox" "guest" "draganddrop" ]
+      [ "virtualisation" "virtualbox" "guest" "dragAndDrop" ]
+    )
+  ];
 
   options.virtualisation.virtualbox.guest = {
     enable = mkOption {
