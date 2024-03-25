From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/53] rPackages.pkgdepends: fix compile error
Date: Mon, 25 Mar 2024 04:18:52 +0000
Message-ID: <298837.patch.3e1c1ccfc8cb@nixpkgs.nixlore.dev>
In-Reply-To: <298837@nixpkgs.nixlore.dev>
References: <298837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298837/commits/3e1c1ccfc8cba4b80dea105910fe84db7f3fee16
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locate patchShebangs correctly

Co-authored-by: Justin Bedő <cu@cua0.org>
---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d96e323a7cdb..777e12e5459a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1507,6 +1507,12 @@ let
         patchShebangs src/library/ps/configure
       '';
     });
+
+    pkgdepends = old.pkgdepends.overrideAttrs (attrs: {
+      postPatch = ''
+        patchShebangs configure
+      '';
+    });
   };
 in
   self
