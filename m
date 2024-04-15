From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] testers.testEqualContents: set pos for better meta.position
Date: Mon, 15 Apr 2024 17:48:41 +0000
Message-ID: <304332.patch.cdc07c985313@nixpkgs.nixlore.dev>
In-Reply-To: <304332@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332/commits/cdc07c9853136d20ac9b90ec0c01f73ac49782b5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 362622d9b7ee..8794ef0397bd 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -17,12 +17,13 @@
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualContents
   # or doc/builders/testers.chapter.md
-  testEqualContents = {
+  testEqualContents = args@{
     assertion,
     actual,
     expected,
   }: runCommand "equal-contents-${lib.strings.toLower assertion}" {
     inherit assertion actual expected;
+    pos = builtins.unsafeGetAttrPos "assertion" args;
   } ''
     echo "Checking:"
     echo "$assertion"
