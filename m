From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.trimWith: Minor doc improvements
Date: Thu, 25 Jul 2024 23:18:36 +0000
Message-ID: <330034.patch.60027e7836d9@nixpkgs.nixlore.dev>
In-Reply-To: <330034@nixpkgs.nixlore.dev>
References: <330034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330034/commits/60027e7836d9b8041f6a610fdcdd84973e7bf8c0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 18ef707750bb..49c625e232c0 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -176,11 +176,12 @@ rec {
 
   /*
     Remove leading and/or trailing whitespace from a string.
+    To remove both leading and trailing whitespace, you can also use [`trim`](#function-library-lib.strings.trim)
 
     Whitespace is defined as any of the following characters:
       " ", "\t" "\r" "\n"
 
-    Type: trimWith :: Attrs -> string -> string
+    Type: trimWith :: { start ? false, end ? false } -> string -> string
 
     Example:
       trimWith { start = true; } "   hello, world!   "}
@@ -190,9 +191,9 @@ rec {
   */
   trimWith =
     {
-      # Trim leading whitespace
+      # Trim leading whitespace (`false` by default)
       start ? false,
-      # Trim trailing whitespace
+      # Trim trailing whitespace (`false` by default)
       end ? false,
     }:
     s:
