From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.bork: use python's default `meta.platforms`
Date: Thu, 01 Aug 2024 15:37:07 +0000
Message-ID: <331546.patch.85afc2222066@nixpkgs.nixlore.dev>
In-Reply-To: <331546@nixpkgs.nixlore.dev>
References: <331546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331546/commits/85afc2222066b16bcaa425309e07a052cad70a84
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`platforms.all` is not technically correct, as CPython itself
is not useable on all the platforms defined in nixpkgs.
---
 pkgs/development/python-modules/bork/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index 1647096d031e..44a8564558e9 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -67,6 +67,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/duckinator/bork";
     license = licenses.mit;
     maintainers = with maintainers; [ nicoo ];
-    platforms = platforms.all;
   };
 }
