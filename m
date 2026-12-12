From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less: patch shebang of less-osc8-open
Date: Sat, 12 Dec 2026 12:12:01 +0000
Message-ID: <601302.patch.9a6372a240d4@nixpkgs.nixlore.dev>
In-Reply-To: <601302@nixpkgs.nixlore.dev>
References: <601302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601302/commits/9a6372a240d4d627db4088553d4330bf92c9518c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/less/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 342859710356..65181915f880 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  bashNonInteractive,
   ncurses,
   pcre2,
   stdenv,
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
+    bashNonInteractive # shebang of libexec/less-osc8-open
     ncurses
     pcre2
   ];
