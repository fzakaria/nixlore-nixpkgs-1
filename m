From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] texlivePackages: omit texsource in Hydra builds
Date: Sun, 18 Feb 2024 22:10:16 +0000
Message-ID: <289854.patch.c30b73b3ec1e@nixpkgs.nixlore.dev>
In-Reply-To: <289854@nixpkgs.nixlore.dev>
References: <289854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289854/commits/c30b73b3ec1ef9359f36750ef4eb76102f5f5952
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index c0bc5078a72b..d11b4c6a97c3 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -76,7 +76,9 @@ let
   outputs = lib.optional hasBinfiles "out" ++
     lib.optional hasRunfiles "tex" ++
     lib.optional hasDocfiles "texdoc" ++
-    lib.optional hasSource "texsource" ++
+    # omit building sources, since as far as we know, installing them is not common
+    # the sources will still be available under drv.texsource
+    # lib.optional hasSource "texsource" ++
     lib.optional hasTlpkg "tlpkg" ++
     lib.optional hasManpages "man" ++
     lib.optional hasInfo "info";
