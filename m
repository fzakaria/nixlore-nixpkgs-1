From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdown-anki-decks: fix build
Date: Mon, 23 Sep 2024 19:48:38 +0000
Message-ID: <344044.patch.e123625aa94e@nixpkgs.nixlore.dev>
In-Reply-To: <344044@nixpkgs.nixlore.dev>
References: <344044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344044/commits/e123625aa94e98f5aadec07ba854762a99991bc1
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/markdown-anki-decks/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/markdown-anki-decks/default.nix b/pkgs/tools/misc/markdown-anki-decks/default.nix
index 178e78bee6ff..b8fbc37ae81e 100644
--- a/pkgs/tools/misc/markdown-anki-decks/default.nix
+++ b/pkgs/tools/misc/markdown-anki-decks/default.nix
@@ -24,13 +24,14 @@ python3.pkgs.buildPythonApplication rec {
 
   dependencies = with python3.pkgs; [
     beautifulsoup4
+    colorama
     genanki
     markdown
     python-frontmatter
     typer
   ];
 
-  # No tests available on Pypi and there is only a failing version assertion test in the repo.
+  # No tests available on PyPI and there is only a failing version assertion test in the repo.
   doCheck = false;
 
   pythonImportsCheck = [
@@ -42,7 +43,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/lukesmurray/markdown-anki-decks";
     changelog = "https://github.com/lukesmurray/markdown-anki-decks/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ totoroot ];
     platforms = platforms.unix;
     mainProgram = "mdankideck";
   };
