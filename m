From: "Florian Richer" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Update lib/tests/misc.nix
Date: Fri, 15 Mar 2024 19:26:57 +0000
Message-ID: <296237.patch.79d215f89828@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/79d215f89828df9d6c7137d3c7f198e734832857
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 lib/tests/misc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d249ddb04178..0cf101dc6f89 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -299,9 +299,9 @@ runTests {
 
   testMakeIncludePathWithPkgs = {
     expr = (makeIncludePath [
-      { dev = "/nix/store/bash"; }
+      { dev = { outPath = "/nix/store/bash"; }; }
       # lib.getOutput "dev" return out if "dev" is not found
-      { out = "/nix/store/openssl"; }
+      { out = { outPath = "/nix/store/openssl"; }; }
     ]);
     expected = "/nix/store/bash/include:/nix/store/openssl/include";
   };
