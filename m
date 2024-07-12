From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdimgtools: sha256 -> hash
Date: Fri, 12 Jul 2024 02:53:54 +0000
Message-ID: <326437.patch.20ea2663062b@nixpkgs.nixlore.dev>
In-Reply-To: <326437@nixpkgs.nixlore.dev>
References: <326437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326437/commits/20ea2663062b7a8410476748634d09e5e31e0062
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sha256 = "...";` is deprecated in favor of SRI hashes, so this replaces
that hash.
---
 pkgs/tools/cd-dvd/cdimgtools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/cd-dvd/cdimgtools/default.nix b/pkgs/tools/cd-dvd/cdimgtools/default.nix
index 84bb2220e8e8..37951654c7b9 100644
--- a/pkgs/tools/cd-dvd/cdimgtools/default.nix
+++ b/pkgs/tools/cd-dvd/cdimgtools/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
   src = fetchFromRepoOrCz {
     repo = "cdimgtools";
     rev = "version/0.3";
-    sha256 = "1hxg3glxj26fh9xnv184sfdc2wi4cnzvn7chz47wcqdsd0d5fn8w";
+    hash = "sha256-HFlXGmi6YcYP+ZAdu79lJHLBmtMEhW17gs4I2ekbr8M=";
   };
 
   nativeBuildInputs = [ autoreconfHook makeWrapper asciidoc perlPackages.PodPerldoc xmlto sourceHighlight docbook_xsl docbook_xml_dtd_45 ];
