From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook2x: fix strictDeps
Date: Sat, 23 Nov 2024 08:43:33 +0000
Message-ID: <358347.patch.52cdd2a1dd6f@nixpkgs.nixlore.dev>
In-Reply-To: <358347@nixpkgs.nixlore.dev>
References: <358347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358347/commits/52cdd2a1dd6f120a94aacdad401582788aaff681
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/pull/328783

Ref: https://github.com/NixOS/nixpkgs/issues/178468
---
 pkgs/by-name/do/docbook2x/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
index f964f7633d9e..4c6da2efa0c2 100644
--- a/pkgs/by-name/do/docbook2x/package.nix
+++ b/pkgs/by-name/do/docbook2x/package.nix
@@ -16,8 +16,9 @@ stdenv.mkDerivation rec {
   # writes its output to stdout instead of creating a file.
   patches = [ ./db2x_texixml-to-stdout.patch ];
 
-  nativeBuildInputs = [ makeWrapper perlPackages.perl texinfo libxslt ];
-  buildInputs = [ groff libxml2 opensp libiconv iconv bash ]
+  strictDpes = true;
+  nativeBuildInputs = [ makeWrapper perlPackages.perl texinfo libxslt iconv ];
+  buildInputs = [ groff libxml2 opensp libiconv bash ]
     ++ (with perlPackages; [ perl XMLSAX XMLParser XMLNamespaceSupport ]);
 
   postConfigure = ''
