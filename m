From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare: use real meek
Date: Mon, 15 Jul 2024 12:46:52 +0000
Message-ID: <327355.patch.87a3ea0e6d22@nixpkgs.nixlore.dev>
In-Reply-To: <327355@nixpkgs.nixlore.dev>
References: <327355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327355/commits/87a3ea0e6d22f1f591e0de220da9a6b415b4e3ab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/onionshare/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 309bfc185aca..18d791f53402 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , fetchpatch
+, meek
 , obfs4
 , python3
 , qt5
@@ -44,9 +45,6 @@ let
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ bbjubjub ];
   };
-
-  # TODO: package meek https://support.torproject.org/glossary/meek/
-  meek = "/meek-not-available";
 in
 rec {
   onionshare = python3.pkgs.buildPythonApplication {
