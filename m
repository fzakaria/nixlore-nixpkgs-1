From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Use allowlist instead of denylist
Date: Sat, 10 Aug 2024 18:17:48 +0000
Message-ID: <333744.patch.306b787e3f3a@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744/commits/306b787e3f3a1ee496f0638bcd56d7baf414220c
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 5c60464d5555..bb792a26666f 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1056,9 +1056,9 @@ rec {
     let
       string = toString arg;
     in
-      if match ".*[]\\[\"'[:space:]\\\\#$&(){}<>|;*?=!~].*" string == null
-      then string
-      else "'${replaceStrings ["'"] ["'\\''"] string}'";
+      if match "[[:alnum:],._+:@%/-]*" string == null
+      then "'${replaceStrings ["'"] ["'\\''"] string}'"
+      else string;
 
   /**
     Quote all arguments that have special characters to be safely passed to the
