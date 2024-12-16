From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.coq-elpi: support master
Date: Mon, 16 Dec 2024 07:05:44 +0000
Message-ID: <365520.patch.9a5df2f5b24c@nixpkgs.nixlore.dev>
In-Reply-To: <365520@nixpkgs.nixlore.dev>
References: <365520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365520/commits/9a5df2f5b24ca9accd36e1e1b91727c86d1bf3b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea27f40ced90be742a1247e0e8ec30b90135860d)
---
 pkgs/development/coq-modules/coq-elpi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 5a6146de50b1..b4aa7727d6ab 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -167,6 +167,10 @@ in
     stdlib
   ];
 
+  preConfigure = ''
+    make elpi/dune || true
+  '';
+
   meta = {
     description = "Coq plugin embedding ELPI";
     maintainers = [ lib.maintainers.cohencyril ];
