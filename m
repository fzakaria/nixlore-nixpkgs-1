From: "bodby" <baraa.homsi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] shantell-sans: init at 1.011
Date: Wed, 13 Nov 2024 08:55:31 +0000
Message-ID: <355623.patch.64abc0a019e3@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623/commits/64abc0a019e39e927a1fa60accd10e35c42f55b6
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 ++++++
 pkgs/data/fonts/shantell-sans/default.nix | 26 +++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/fonts/shantell-sans/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 74b8a15d61f3..2cfaa4e16248 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3041,6 +3041,12 @@
     githubId = 6375609;
     name = "Bob van der Linden";
   };
+  bodby = {
+    email = "baraa.homsi@proton.me";
+    github = "bodby";
+    githubId = 49784526;
+    name = "bodby";
+  };
   bodil = {
     email = "nix@bodil.org";
     github = "bodil";
diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
new file mode 100644
index 000000000000..5636b209db68
--- /dev/null
+++ b/pkgs/data/fonts/shantell-sans/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchzip, stdenvNoCC }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "shantell-sans";
+  version = "1.011";
+
+  src = fetchzip {
+    url = "https://github.com/arrowtype/shantell-sans/releases/download/${version}/Shantell_Sans_${version}.zip";
+    hash = "sha256-xgE4BSl2A7yeVP5hWWUViBDoU8pZ8KkJJrsSfGRIjOk=";
+  };
+
+  installPhase = ''
+    install -D -t $out/share/fonts/opentype/ $(find $src -type f -name '*.otf')
+
+    install -D -t $out/share/fonts/truetype/ "$(find $src -type f -name '*.ttf')"
+    mv $out/share/fonts/truetype/"ShantellSans[BNCE,INFM,SPAC,ital,wght].ttf" $out/share/fonts/truetype/Shantell_Sans_Variable.ttf
+  '';
+
+  meta = with lib; {
+    homepage = "https://shantellsans.com/";
+    description = "A marker-style font built for creative expression, typographic play, and animation.";
+    license = licenses.ofl;
+    maintainers = [ maintainers.bodby ];
+    platforms = platforms.all;
+  };
+}
