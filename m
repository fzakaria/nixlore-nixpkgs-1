From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.spacy: unmark as broken
Date: Wed, 07 May 2025 10:13:09 +0000
Message-ID: <404881.patch.292285990678@nixpkgs.nixlore.dev>
In-Reply-To: <404881@nixpkgs.nixlore.dev>
References: <404881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404881/commits/292285990678a04b96a7d8707234fb40a3d430fa
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the breakage is fixed by reverting
python3Packages.thinc: 9.1.1 -> 8.3.6
---
 pkgs/development/python-modules/spacy/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index b961fe45942e..8389430e1e24 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -144,7 +144,5 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "spacy";
-    # Cython.Compiler.Errors.CompileError: spacy/ml/parser_model.pyx
-    broken = true;
   };
 }
