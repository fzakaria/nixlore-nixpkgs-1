From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xsltproc` from `libxslt` produces broken man pages from docbook files
Date: Tue, 03 Sep 2024 06:46:40 +0000
Message-ID: <339078.c2325725699@nixpkgs.nixlore.dev>
In-Reply-To: <339078@nixpkgs.nixlore.dev>
References: <339078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339078#issuecomment-2325725699
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is actually in the `xmlto` package. The upstream points to the online stylesheet without namespaces and it is patched to point to the namespaced one. With this change the generated manpages for `xmlto` and `xdg-utils` are fixed:
```patch
diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
index a29ef2aae..dc8d14793 100644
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
 ```
This also explains why `xdg-user-dir` was unaffected since it's not using `xmlto` but calls `xsltproc` directly.
