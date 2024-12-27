From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "folly: disable tests on Clang for now"
Date: Fri, 27 Dec 2024 19:36:19 +0000
Message-ID: <368623.patch.6d0a72859d3b@nixpkgs.nixlore.dev>
In-Reply-To: <368623@nixpkgs.nixlore.dev>
References: <368623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368623/commits/6d0a72859d3b122fb372bead94aa5785503dab13
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not necessary for the version on `staging`.

This reverts commit 5fd9539a406858aea19756e0aab708f7e83773d1.
---
 pkgs/by-name/fo/folly/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index a6cdf6121ee4..52a411ca77f7 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -122,8 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  # Temporary fix until next `staging` cycle.
-  doCheck = !stdenv.cc.isClang;
+  doCheck = true;
 
   patches = [
     # The base template for std::char_traits has been removed in LLVM 19
