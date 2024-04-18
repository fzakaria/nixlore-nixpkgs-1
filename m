From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use direct function application syntax
Date: Thu, 18 Apr 2024 22:57:39 +0000
Message-ID: <305163.patch.03959029e6b4@nixpkgs.nixlore.dev>
In-Reply-To: <305163@nixpkgs.nixlore.dev>
References: <305163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305163/commits/03959029e6b4a8127738f44aa4587fbab421ea48
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/build-support/writers/scripts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 7c22f0b22e98..0d42b84b188e 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -930,7 +930,7 @@ rec {
             if libraries == [ ] then
               python.interpreter
             else if (lib.isFunction libraries) then
-              (python.withPackages (ps: libraries ps)).interpreter
+              (python.withPackages libraries).interpreter
             else
               (python.withPackages (ps: libraries)).interpreter
           else
