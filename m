From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdbctl: use native way to refer the mmdb path
Date: Wed, 30 Oct 2024 11:21:44 +0000
Message-ID: <352356.patch.6a0f2c7bfd9d@nixpkgs.nixlore.dev>
In-Reply-To: <352356@nixpkgs.nixlore.dev>
References: <352356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352356/commits/6a0f2c7bfd9dd5af0011ea8c82c1a7b839b86c26
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdbctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmdbctl/package.nix b/pkgs/by-name/mm/mmdbctl/package.nix
index ecd79f02e9c1..c91b82c2644a 100644
--- a/pkgs/by-name/mm/mmdbctl/package.nix
+++ b/pkgs/by-name/mm/mmdbctl/package.nix
@@ -38,8 +38,8 @@ buildGoModule rec {
 
   passthru.tests = {
     simple = runCommand "${pname}-test" { } ''
-      ${lib.getExe mmdbctl} verify ${dbip-country-lite}/share/dbip/dbip-country-lite.mmdb | grep valid
-      ${lib.getExe mmdbctl} metadata ${dbip-country-lite}/share/dbip/dbip-country-lite.mmdb | grep DBIP-Country-Lite
+      ${lib.getExe mmdbctl} verify ${dbip-country-lite.mmdb} | grep valid
+      ${lib.getExe mmdbctl} metadata ${dbip-country-lite.mmdb} | grep DBIP-Country-Lite
       touch $out
     '';
   };
