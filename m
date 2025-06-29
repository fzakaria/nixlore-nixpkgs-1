From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] stdenv: pURL review suggestions - part 4
Date: Sun, 29 Jun 2025 21:54:46 +0000
Message-ID: <421125.patch.83b6d2e657e2@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125/commits/83b6d2e657e2bbc19d55c48b0a888988014ac805
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 92a83de0f051..115f8b5e867e 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -167,12 +167,7 @@ lib.makeOverridable (
       // passthruAttrs
       // {
         inherit name;
-
-        # fetchurl / fetchzip is not a function, but fetchurlBoot is - ensure that the parameter is accepted and passed through
-        ${
-          if (!builtins.isFunction fetcher || (builtins.functionArgs fetcher) ? meta) then "meta" else null
-        } =
-          newMeta;
+        meta = newMeta;
       };
   in
 
