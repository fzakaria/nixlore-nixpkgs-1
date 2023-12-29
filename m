From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] add to example
Date: Fri, 29 Dec 2023 12:55:50 +0000
Message-ID: <277534.patch.b0f542304df4@nixpkgs.nixlore.dev>
In-Reply-To: <277534@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534/commits/b0f542304df44f97abe8c497dce917c53d7cd972
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/trivial-build-helpers.chapter.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index c8c141cc83e5..d21b311516d9 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -72,6 +72,9 @@ Each of these functions will cause a derivation to be produced.  When you coerce
 Some of these functions will put the resulting files within a directory inside the derivation output.  If you need to refer to the resulting files somewhere else in Nix code, remember to append the path to the file  For example:
 
 ```nix
+
+# if the derivation destination is a directory....
+
 my-file = writeTextFile {
   name = "my-file";
   text = ''
@@ -80,6 +83,9 @@ my-file = writeTextFile {
   destination = "/share/my-file";
 }
 
+# remember to tack on "/share/my-file" to the derivation path when
+# using it elsewhere.
+
 writeShellScript "evaluate-my-file.sh" ''
   cat ${my-file}/share/my-file
 '';
