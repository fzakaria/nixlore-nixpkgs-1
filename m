From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc: document texliveSmall.overrideAttrs arguments for adding doc packages
Date: Sun, 19 May 2024 17:40:38 +0000
Message-ID: <312945.patch.673b43c9732d@nixpkgs.nixlore.dev>
In-Reply-To: <312945@nixpkgs.nixlore.dev>
References: <312945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312945/commits/673b43c9732d1b5fb9528fe3825dc86f3aaefef0
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.section.md | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index b6fb1099a4a4..a0b87c785004 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -34,13 +34,11 @@ Release 23.11 ships with a new interface that will eventually replace `texlive.c
   ```
   Note that the packages in `texlive.pkgs` are only provided for search purposes and must not be used directly.
 
-- **Experimental and subject to change without notice:** to add the documentation for all packages in the environment, use
+- To add the documentation for all packages in the environment, use
   ```nix
-  texliveSmall.__overrideTeXConfig { withDocs = true; }
+  texliveSmall.overrideAttrs { withDocs = true; }
   ```
-  This can be applied before or after calling `withPackages`.
-
-  The function currently support the parameters `withDocs`, `withSources`, and `requireTeXPackages`.
+  This can be applied before or after calling `withPackages`. The boolean option `withSources` adds source packages.
 
 ## User's guide {#sec-language-texlive-user-guide}
 
