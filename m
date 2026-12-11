From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pixz: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:43 +0000
Message-ID: <600993.patch.e0a066a9a3af@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/e0a066a9a3af8d56c728acd782f56017c1016c52
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixz/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixz/package.nix b/pkgs/by-name/pi/pixz/package.nix
index dc3b398874be..bdd3c10e4bd1 100644
--- a/pkgs/by-name/pi/pixz/package.nix
+++ b/pkgs/by-name/pi/pixz/package.nix
@@ -19,14 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "pixz";
   version = "1.0.7";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoconf
     automake
+    asciidoc
   ];
   buildInputs = [
     libtool
-    asciidoc
     libxslt
     libxml2
     docbook_xml_dtd_45
