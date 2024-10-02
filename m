From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlto: Use non-namespaced stylesheets
Date: Wed, 02 Oct 2024 16:28:55 +0000
Message-ID: <345971.patch.377722f3dc69@nixpkgs.nixlore.dev>
In-Reply-To: <345971@nixpkgs.nixlore.dev>
References: <345971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345971/commits/377722f3dc69984c35c5b1e913ca2388824b0e0d
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/xmlto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
index a29ef2aaed69..dc8d14793b75 100644
--- a/pkgs/tools/typesetting/xmlto/default.nix
+++ b/pkgs/tools/typesetting/xmlto/default.nix
@@ -4,7 +4,7 @@
   coreutils,
   docbook_xml_dtd_45,
   docbook_xsl,
-  docbook-xsl-ns,
+  docbook-xsl-nons,
   fetchgit,
   findutils,
   flex,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     for f in format/docbook/* xmlto.in; do
       substituteInPlace $f \
-        --replace-fail "http://docbook.sourceforge.net/release/xsl/current" "${docbook-xsl-ns}/xml/xsl/docbook"
+        --replace-fail "http://docbook.sourceforge.net/release/xsl/current" "${docbook-xsl-nons}/xml/xsl/docbook"
     done
   '';
 
