From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldeep: unbreak by relaxing termcolor
Date: Sat, 26 Apr 2025 16:15:30 +0000
Message-ID: <402068.patch.5ace94005e4e@nixpkgs.nixlore.dev>
In-Reply-To: <402068@nixpkgs.nixlore.dev>
References: <402068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402068/commits/5ace94005e4e7a1ceabb359e2adccf541fb43f0e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/294996567
---
 pkgs/by-name/ld/ldeep/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ld/ldeep/package.nix b/pkgs/by-name/ld/ldeep/package.nix
index 26fd82f30d60..029e19d5c9ad 100644
--- a/pkgs/by-name/ld/ldeep/package.nix
+++ b/pkgs/by-name/ld/ldeep/package.nix
@@ -17,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "termcolor"
     "cryptography"
     "ldap3-bleeding-edge"
   ];
