From: "j.r" <j.r@jugendhacker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gotosocial: do not skip TestValidateEmail
Date: Thu, 11 Apr 2024 10:18:52 +0000
Message-ID: <303321.patch.d244dc962d48@nixpkgs.nixlore.dev>
In-Reply-To: <303321@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321/commits/d244dc962d48cabbb000ccd0eac73f07e77833cc
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was fixed by https://github.com/superseriousbusiness/gotosocial/pull/2760
---
 pkgs/servers/gotosocial/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
index 15df147324a9..77961869d51a 100644
--- a/pkgs/servers/gotosocial/default.nix
+++ b/pkgs/servers/gotosocial/default.nix
@@ -49,9 +49,6 @@ buildGoModule rec {
       skippedTests = [
         # See: https://github.com/superseriousbusiness/gotosocial/issues/2651
         "TestPage/minID,_maxID_and_limit_set"
-        # See: https://github.com/superseriousbusiness/gotosocial/pull/2760. Stop skipping
-        # this test when fixed for go 1.21.8 and above
-        "TestValidationTestSuite/TestValidateEmail"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
