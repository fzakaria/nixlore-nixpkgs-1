From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.dokuwiki: Fix tests
Date: Sun, 01 Jun 2025 15:56:05 +0000
Message-ID: <412969.patch.67da1e3518a3@nixpkgs.nixlore.dev>
In-Reply-To: <412969@nixpkgs.nixlore.dev>
References: <412969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412969/commits/67da1e3518a3513d6311d9170c13df15dd29394a
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the bootstrap theme (we need just any theme for testing if
themes work) fixed the issue of the failing test.
---
 nixos/tests/dokuwiki.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
index 2ae25c850011..e59fa409a128 100644
--- a/nixos/tests/dokuwiki.nix
+++ b/nixos/tests/dokuwiki.nix
@@ -5,12 +5,12 @@ let
 
   template-bootstrap3 = pkgs.stdenv.mkDerivation rec {
     name = "bootstrap3";
-    version = "2022-07-27";
+    version = "2024-02-06";
     src = pkgs.fetchFromGitHub {
       owner = "giterlizzi";
       repo = "dokuwiki-template-bootstrap3";
       rev = "v${version}";
-      hash = "sha256-B3Yd4lxdwqfCnfmZdp+i/Mzwn/aEuZ0ovagDxuR6lxo=";
+      hash = "sha256-PSA/rHMkM/kMvOV7CP1byL8Ym4Qu7a4Rz+/aPX31x9k=";
     };
     installPhase = "mkdir -p $out; cp -R * $out/";
   };
