From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] netbox: setup update script
Date: Wed, 23 Apr 2025 12:28:40 +0000
Message-ID: <401110.patch.e01cac1f87f9@nixpkgs.nixlore.dev>
In-Reply-To: <401110@nixpkgs.nixlore.dev>
References: <401110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401110/commits/e01cac1f87f9298e8749436cb50ec1cd75bd2d03
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_2/package.nix b/pkgs/by-name/ne/netbox_4_2/package.nix
index 6783642a59bd..5fb940f7ab6d 100644
--- a/pkgs/by-name/ne/netbox_4_2/package.nix
+++ b/pkgs/by-name/ne/netbox_4_2/package.nix
@@ -4,6 +4,7 @@
   python3,
   plugins ? _ps: [ ],
   nixosTests,
+  nix-update-script,
 }:
 let
   py = python3.override {
@@ -112,6 +113,7 @@ py.pkgs.buildPythonApplication rec {
       netbox = nixosTests.netbox_4_2;
       inherit (nixosTests) netbox-upgrade;
     };
+    updateScript = nix-update-script { };
   };
 
   meta = {
