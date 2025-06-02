From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] sublime_syntax_converter: hardcode pname
Date: Mon, 02 Jun 2025 15:17:13 +0000
Message-ID: <413258.patch.b814dea5d058@nixpkgs.nixlore.dev>
In-Reply-To: <413258@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258/commits/b814dea5d058f623596d54ef0cfd30078dd78c64
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublime_syntax_convertor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sublime_syntax_convertor/package.nix b/pkgs/by-name/su/sublime_syntax_convertor/package.nix
index 2a654168bccb..93801fc5fabd 100644
--- a/pkgs/by-name/su/sublime_syntax_convertor/package.nix
+++ b/pkgs/by-name/su/sublime_syntax_convertor/package.nix
@@ -4,12 +4,12 @@
   bundlerUpdateScript,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "sublime_syntax_convertor";
   gemdir = ./.;
   exes = [ "sublime_syntax_convertor" ];
 
-  passthru.updateScript = bundlerUpdateScript pname;
+  passthru.updateScript = bundlerUpdateScript "sublime_syntax_convertor";
 
   meta = {
     description = "Converts tmLanguage to sublime-syntax";
