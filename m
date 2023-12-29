From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] Move prose
Date: Fri, 29 Dec 2023 12:55:52 +0000
Message-ID: <277534.patch.cec3e9441cb0@nixpkgs.nixlore.dev>
In-Reply-To: <277534@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534/commits/cec3e9441cb04878705536d2861d92060ec7f86e
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Groleau <alex@proof.construction>
---
 doc/build-helpers/trivial-build-helpers.chapter.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 398fb60fc880..d90fee192b25 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -71,9 +71,9 @@ Each of these functions will cause a derivation to be produced.  When you coerce
 :::: {.warning}
 Some of these functions will put the resulting files within a directory inside the derivation output.  If you need to refer to the resulting files somewhere else in Nix code, remember to append the path to the file  For example:
 
-```nix
 
-# if the derivation destination is a directory....
+If the derivation destination is a directory...
+```nix
 
 my-file = writeTextFile {
   name = "my-file";
@@ -83,13 +83,13 @@ my-file = writeTextFile {
   destination = "/share/my-file";
 }
 
-# remember to tack on "/share/my-file" to the derivation path when
-# using it elsewhere.
-
 writeShellScript "evaluate-my-file.sh" ''
   cat ${my-file}/share/my-file
 '';
 ```
+::: {.note}
+Remember to tack on "/share/my-file" to the derivation path when using it elsewhere.
+:::
 ::::
 
 ### `writeTextFile` {#trivial-builder-writeTextFile}
