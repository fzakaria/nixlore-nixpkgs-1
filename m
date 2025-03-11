From: "Jorik" <vanveenjorik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.textual-autocomplete: use generic buildPythonPackage
Date: Tue, 11 Mar 2025 08:27:48 +0000
Message-ID: <388923.patch.c5624ceea0a2@nixpkgs.nixlore.dev>
In-Reply-To: <388923@nixpkgs.nixlore.dev>
References: <388923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388923/commits/c5624ceea0a2a59776dc006dbb7fa9ae0e5a0c19
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-autocomplete/default.nix          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
index c609a33b77b0..17e990e68451 100644
--- a/pkgs/development/python-modules/textual-autocomplete/default.nix
+++ b/pkgs/development/python-modules/textual-autocomplete/default.nix
@@ -1,13 +1,14 @@
 {
   lib,
-  python3,
   fetchFromGitHub,
+  buildPythonPackage,
+
   poetry-core,
   textual,
   typing-extensions,
   hatchling,
 }:
-python3.pkgs.buildPythonPackage rec {
+buildPythonPackage {
   pname = "textual_autocomplete";
   version = "3.0.0a13";
   pyproject = true;
