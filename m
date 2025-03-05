From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cero: disable tests
Date: Wed, 05 Mar 2025 08:50:57 +0000
Message-ID: <387240.patch.ceb13880d327@nixpkgs.nixlore.dev>
In-Reply-To: <387240@nixpkgs.nixlore.dev>
References: <387240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387240/commits/ceb13880d32737269ab66f6e7d730db6d484e1a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cero/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ce/cero/package.nix b/pkgs/by-name/ce/cero/package.nix
index 4784df65e839..77c88389a9c2 100644
--- a/pkgs/by-name/ce/cero/package.nix
+++ b/pkgs/by-name/ce/cero/package.nix
@@ -22,6 +22,9 @@ buildGoModule rec {
     "-w"
   ];
 
+  # Tests are comparing output
+  doCheck = false;
+
   meta = with lib; {
     description = "Scrape domain names from SSL certificates of arbitrary hosts";
     homepage = "https://github.com/glebarez/cero";
