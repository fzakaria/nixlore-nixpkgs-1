From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] doc: use preHook to simplify TeX Live package example
Date: Sun, 19 May 2024 17:40:39 +0000
Message-ID: <312945.patch.e2463f88a019@nixpkgs.nixlore.dev>
In-Reply-To: <312945@nixpkgs.nixlore.dev>
References: <312945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312945/commits/e2463f88a0192a6a1e9edc26deee1ebbe86d391e
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.section.md | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index a0b87c785004..ac82983bf3cb 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -142,13 +142,12 @@ let
       runHook postUnpack
     '';
 
-    nativeBuildInputs = [
-      (texliveSmall.withPackages (ps: with ps; [ cm-super hypdoc latexmk ]))
-      # multiple-outputs.sh fails if $out is not defined
-      (writeShellScript "force-tex-output.sh" ''
-        out="''${tex-}"
-      '')
-    ];
+    nativeBuildInputs = [ (texliveSmall.withPackages (ps: with ps; [ cm-super hypdoc latexmk ])) ];
+
+    # multiple-outputs.sh fails if $out is not defined
+    preHook = ''
+      export out="''${tex-}"
+    '';
 
     dontConfigure = true;
 
