From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.sqlite-vec: re-enable on x86_64-darwin
Date: Sun, 13 Jul 2025 17:57:41 +0000
Message-ID: <424873.patch.20bab3e6d5a5@nixpkgs.nixlore.dev>
In-Reply-To: <424873@nixpkgs.nixlore.dev>
References: <424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424873/commits/20bab3e6d5a578dbc4f7d4afefc662f19a36113e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparent intel build failure was triggered when building under Rosetta due to torch ARM issue.
---
 pkgs/development/python-modules/sqlite-vec/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
index 7a389f10d40f..fa5786b24425 100644
--- a/pkgs/development/python-modules/sqlite-vec/default.nix
+++ b/pkgs/development/python-modules/sqlite-vec/default.nix
@@ -80,9 +80,5 @@ buildPythonPackage rec {
   meta = sqlite-vec-c.meta // {
     description = "Python bindings for sqlite-vec";
     maintainers = [ lib.maintainers.sarahec ];
-    badPlatforms = [
-      # segfaults during test
-      "x86_64-darwin"
-    ];
   };
 }
