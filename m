From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] natural-docs: add symlink to old executable name
Date: Fri, 11 Dec 2026 14:00:09 +0000
Message-ID: <600826.patch.dba0d840ebe5@nixpkgs.nixlore.dev>
In-Reply-To: <600826@nixpkgs.nixlore.dev>
References: <600826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600826/commits/dba0d840ebe5e317d1b9b3ab5cc57e67e6758d1e
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/natural-docs/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/na/natural-docs/package.nix b/pkgs/by-name/na/natural-docs/package.nix
index f5036c946378..756913506bf4 100644
--- a/pkgs/by-name/na/natural-docs/package.nix
+++ b/pkgs/by-name/na/natural-docs/package.nix
@@ -33,6 +33,10 @@ buildDotnetModule (finalAttrs: {
       .${stdenv.hostPlatform.system}
     }"
   ];
+  postFixup = ''
+    # symlink to the old wrapped binary name
+    ln -s $out/bin/naturaldocs $out/bin/NaturalDocs
+  '';
 
   meta = {
     description = "Documentation generator for multiple programming languages";
