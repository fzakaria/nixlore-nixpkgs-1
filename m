From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] no need to build anything at all
Date: Tue, 21 May 2024 14:08:21 +0000
Message-ID: <313408.patch.3ae054af57c2@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/3ae054af57c286824341c13402e5f888337bd8f6
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index e3760aae5b93..14c828b02a06 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -107,13 +107,12 @@ in pkgs.stdenv.mkDerivation {
 
   buildPhase = let
     pythonInterpreterTable = pkgs.callPackage ./doc-support/python-interpreter-table.nix {};
-    replaced = with lib.strings; replaceStrings
+    pythonSection = with lib.strings; replaceStrings
       [ "@python-interpreter-table@" ]
       [ pythonInterpreterTable ]
       (readFile ./languages-frameworks/python.section.md);
-    pythonSection = pkgs.writeText "python.section.substituted.md" replaced;
   in ''
-    cp ${pythonSection} ./languages-frameworks/python.section.md
+    cp ${builtins.toFile "python.section.md" pythonSection} ./languages-frameworks/python.section.md
 
     cat \
       ./functions/library.md.in \
