From: "Ate329" <justin.he814@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdouros: fix dn-works fonts issue
Date: Mon, 09 Sep 2024 16:16:27 +0000
Message-ID: <340808.patch.0a69f06ffded@nixpkgs.nixlore.dev>
In-Reply-To: <340808@nixpkgs.nixlore.dev>
References: <340808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340808/commits/0a69f06ffded28ca7079df6060d15064139db1ef
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 284f21cb96b56493e814c9880de4570f78d62858)
---
 pkgs/data/fonts/gdouros/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
index c12e3f8e9fd3..e407d5de6d85 100644
--- a/pkgs/data/fonts/gdouros/default.nix
+++ b/pkgs/data/fonts/gdouros/default.nix
@@ -17,7 +17,7 @@ let
     inherit pname version;
 
     src = fetchzip {
-      url = "https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
+      url = "https://web.archive.org/web/20240212172059/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
       stripRoot = false;
       inherit hash;
     };
@@ -34,12 +34,12 @@ let
 
     meta = {
       inherit description;
-      # see https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
+      # see https://web.archive.org/web/20240212172059/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
       # quite draconian: non-commercial, no modifications,
       # no redistribution, "a single instantiation and no
       # network installation"
       license = lib.licenses.unfree;
-      homepage = "https://dn-works.com/ufas/";
+      homepage = "https://web.archive.org/web/20240212172059/https://dn-works.com/ufas/";
     };
   };
 in
