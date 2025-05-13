From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] python312Packages.cgal: unbreak on Darwin
Date: Tue, 13 May 2025 07:28:39 +0000
Message-ID: <406692.patch.ea2bdd28cb72@nixpkgs.nixlore.dev>
In-Reply-To: <406692@nixpkgs.nixlore.dev>
References: <406692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406692/commits/ea2bdd28cb722d94bdbd992591024fdab4faec0a
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cgal/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
index cdebc76a1827..fe91cb60505c 100644
--- a/pkgs/development/python-modules/cgal/default.nix
+++ b/pkgs/development/python-modules/cgal/default.nix
@@ -83,7 +83,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/CGAL/cgal-swig-bindings";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ pbsds ];
-    # error: no template named 'unary_function' in namespace 'boost::functional::detail'
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
