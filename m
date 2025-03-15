From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tests/lua-5: fix checkPropogatedBuildInputs test
Date: Sat, 15 Mar 2025 14:13:10 +0000
Message-ID: <390140.patch.609b8b61bede@nixpkgs.nixlore.dev>
In-Reply-To: <390140@nixpkgs.nixlore.dev>
References: <390140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390140/commits/609b8b61bedee03bbcdd5f26266636e3706afdb5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies changed in https://github.com/NixOS/nixpkgs/pull/342196
---
 .../development/interpreters/lua-5/tests/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
index b97266bcf83e..92c6b69e5fcb 100644
--- a/pkgs/development/interpreters/lua-5/tests/default.nix
+++ b/pkgs/development/interpreters/lua-5/tests/default.nix
@@ -123,12 +123,14 @@ pkgs.recurseIntoAttrs ({
   checkPropagatedBuildInputs =
     pkgs.runCommandLocal "test-${lua.name}-setup-hook"
       ({
-        # lua-curl is a propagatedBuildInput of rest-nvim has
         buildInputs = [ lua.pkgs.rest-nvim ];
       })
-      (''
-        ${lua}/bin/lua -e "require'cURL'"
-        touch $out
-      '');
+      # `xml2lua` is a propagatedBuildInput of rest-nvim
+      (
+        ''
+          ${lua}/bin/lua -e "require'xml2lua'"
+          touch $out
+        ''
+      );
 
 })
