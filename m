From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tex-match: remove
Date: Tue, 24 Sep 2024 07:55:49 +0000
Message-ID: <344155.patch.82459a8dc1f9@nixpkgs.nixlore.dev>
In-Reply-To: <344155@nixpkgs.nixlore.dev>
References: <344155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344155/commits/82459a8dc1f97f9e4a3e96e7b0964b624409de5b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/tex-match/default.nix     | 28 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/tex-match/default.nix

diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
deleted file mode 100644
index 18dffb657c89..000000000000
--- a/pkgs/tools/typesetting/tex/tex-match/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ rustPlatform, fetchFromGitHub, gtk3, pkg-config, glib, lib }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tex-match";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "zoeyfyi";
-    repo = "TeX-Match";
-    rev = "v${version}";
-    sha256 = "1yb81j7mbqqb8jcn78dx4ydp7ncbzvaczkli6cqay5jf5j6dbk1z";
-  };
-
-  nativeBuildInputs = [ pkg-config glib ];
-
-  buildInputs = [ gtk3 ];
-
-  cargoHash = "sha256-Vgcfir7Mg0mTpN6nx2P2gGcXSoB7iBRVkGTpO1nmMI4=";
-
-  meta = with lib; {
-    description = "Search through over 1000 different LaTeX symbols by sketching. A desktop version of detexify";
-    mainProgram = "tex-match";
-    homepage = "https://tex-match.zoey.fyi/";
-    license = licenses.mit;
-    maintainers = [ maintainers.bootstrap-prime ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bdddfc317658..93e6976a224b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1244,6 +1244,7 @@ mapAliases {
   pgtap = postgresqlPackages.pgtap;
   plv8 = postgresqlPackages.plv8;
   postgis = postgresqlPackages.postgis;
+  tex-match = throw "'tex-match' has been removed due to lack of maintenance upstream. Consider using 'hieroglyphic' instead"; # Added 2024-09-24
   texinfo5 = throw "'texinfo5' has been removed from nixpkgs"; # Added 2024-09-10
   timescaledb = postgresqlPackages.timescaledb;
   tsearch_extras = postgresqlPackages.tsearch_extras;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..d42330381f5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5047,8 +5047,6 @@ with pkgs;
 
   tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
 
-  tex-match = callPackage ../tools/typesetting/tex/tex-match { };
-
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
   # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
