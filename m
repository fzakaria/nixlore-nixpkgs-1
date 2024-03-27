From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: readd builtins.currentSystem to make-test-python.nix
Date: Wed, 27 Mar 2024 13:42:02 +0000
Message-ID: <299501.patch.d9039fcdd254@nixpkgs.nixlore.dev>
In-Reply-To: <299501@nixpkgs.nixlore.dev>
References: <299501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299501/commits/d9039fcdd2547d8eb62956ddbcd44a93a869cd91
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is more nuance in the  ways people expect to run tests,
as such this still has some breakage. Revert for now.
---
 nixos/tests/make-test-python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/make-test-python.nix b/nixos/tests/make-test-python.nix
index 32531fffd2bf..28569f1d2955 100644
--- a/nixos/tests/make-test-python.nix
+++ b/nixos/tests/make-test-python.nix
@@ -1,5 +1,5 @@
 f: {
-  system,
+  system ? builtins.currentSystem,
   pkgs ? import ../.. { inherit system; config = {}; overlays = []; },
   ...
 } @ args:
