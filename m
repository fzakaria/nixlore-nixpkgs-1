From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] texlive.withPackages: drop package ordering guarantees in texlive.combine emulation
Date: Sun, 19 May 2024 17:40:34 +0000
Message-ID: <312945.patch.587bfb5081a3@nixpkgs.nixlore.dev>
In-Reply-To: <312945@nixpkgs.nixlore.dev>
References: <312945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312945/commits/587bfb5081a34b7773704cfa9d345d8cc5cfe4c5
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The special package ordering was useful to guarantee that
texlive.combine would not change evaluation during the transition to
texlive.withPackages, and it is not needed any more.
---
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 148e51f55de5..59577a2b3f6e 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -100,11 +100,7 @@ let
       else otherOutputs.tlpkg or [ ] ++ specifiedOutputs.tlpkg or [ ];
 
     nonbin = if __fromCombineWrapper then builtins.filter (p: p.tlType != "bin" && p.tlType != "tlpkg") all # texlive.combine: legacy filter
-      else (if __combine then # texlive.combine: emulate old input ordering to avoid rebuilds
-        lib.concatMap (p: lib.optional (p ? tex) p.tex
-          ++ lib.optional ((withDocs || p ? man) && p ? texdoc) p.texdoc
-          ++ lib.optional (withSources && p ? texsource) p.texsource) specified.wrong
-        else otherOutputs.tex or [ ]
+      else (otherOutputs.tex or [ ]
           ++ lib.optionals withDocs (otherOutputs.texdoc or [ ])
           ++ lib.optionals withSources (otherOutputs.texsource or [ ]))
         ++ specifiedOutputs.tex or [ ] ++ specifiedOutputs.texdoc or [ ] ++ specifiedOutputs.texsource or [ ];
