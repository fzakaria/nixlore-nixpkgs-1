From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.foldl': avoid unnecessary function call
Date: Fri, 15 Mar 2024 22:49:22 +0000
Message-ID: <296272.patch.9beef9f1ba3c@nixpkgs.nixlore.dev>
In-Reply-To: <296272@nixpkgs.nixlore.dev>
References: <296272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296272/commits/9beef9f1ba3c97c939c38af5c0ea6752fff11bb5
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index b12b78754a38..d8cf8732d239 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -254,13 +254,11 @@ rec {
   foldl' =
     op:
     acc:
-    list:
-
     # The builtin `foldl'` is a bit lazier than one might expect.
     # See https://github.com/NixOS/nix/pull/7158.
     # In particular, the initial accumulator value is not forced before the first iteration starts.
     builtins.seq acc
-      (builtins.foldl' op acc list);
+      (builtins.foldl' op acc);
 
   /**
     Map with index starting from 0
