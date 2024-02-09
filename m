From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib.strings: Remove unneeded polyfill
Date: Fri, 09 Feb 2024 04:42:47 +0000
Message-ID: <287369.patch.f2c837700d25@nixpkgs.nixlore.dev>
In-Reply-To: <287369@nixpkgs.nixlore.dev>
References: <287369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287369/commits/f2c837700d25999cad451e9167d2823981669676
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.3 (the minimum version needed to evaluate Nixpkgs) supports these, so no need to keep them around.
---
 lib/strings.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 7083576dd529..47ee095f1b68 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -95,8 +95,7 @@ rec {
         concatStringsSep "/" ["usr" "local" "bin"]
         => "usr/local/bin"
   */
-  concatStringsSep = builtins.concatStringsSep or (separator: list:
-    lib.foldl' (x: y: x + y) "" (intersperse separator list));
+  concatStringsSep = builtins.concatStringsSep;
 
   /* Maps a function over a list of strings and then concatenates the
      result with the specified separator interspersed between
