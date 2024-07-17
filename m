From: "Tom Hunze" <github@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwe: add setuptools for python 3.12
Date: Wed, 17 Jul 2024 09:30:12 +0000
Message-ID: <327870.patch.f8e308d570aa@nixpkgs.nixlore.dev>
In-Reply-To: <327870@nixpkgs.nixlore.dev>
References: <327870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327870/commits/f8e308d570aa609d7eba81c0f756b634f1a4d762
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GWE still depends on distutils, which was removed in Python 3.12.
setuptools ships with a copy of distutils, so we can use it as a
workaround until GWE is fixed.
---
 pkgs/tools/misc/gwe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/gwe/default.nix b/pkgs/tools/misc/gwe/default.nix
index b68fcdb30d30..b1e793572711 100644
--- a/pkgs/tools/misc/gwe/default.nix
+++ b/pkgs/tools/misc/gwe/default.nix
@@ -29,6 +29,7 @@ let
    rx
    gtk3
    reactivex
+   setuptools
  ]);
 in stdenv.mkDerivation rec {
   pname = "gwe";
