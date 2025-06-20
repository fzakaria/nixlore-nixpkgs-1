From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-server.webUi: remove non-existent attribute
Date: Fri, 20 Jun 2025 16:08:26 +0000
Message-ID: <418472.patch.e507c6c3d3fc@nixpkgs.nixlore.dev>
In-Reply-To: <418472@nixpkgs.nixlore.dev>
References: <418472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418472/commits/e507c6c3d3fcb964b98851f6335f57bd45adce94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before ther change `actual-server` exported unevaluatable `webUi`
attribute:

    $ nix eval --impure --expr 'with import ./. {}; actual-server.webUi'
    error:
       … while evaluating the attribute 'webUi'
         at pkgs/by-name/ac/actual-server/package.nix:111:39:
          110|   passthru = {
          111|     inherit (finalAttrs) offlineCache webUi;
             |                                       ^
          112|     tests = nixosTests.actual;

       error: attribute 'webUi' missing
       at pkgs/by-name/ac/actual-server/package.nix:111:39:
          110|   passthru = {
          111|     inherit (finalAttrs) offlineCache webUi;
             |                                       ^
          112|     tests = nixosTests.actual;

(cherry picked from commit 74d37cf3481117423817fa0d605f4945a6417030)
---
 pkgs/by-name/ac/actual-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 9bd37d184250..98dab0b6b714 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit (finalAttrs) offlineCache webUi;
+    inherit (finalAttrs) offlineCache;
     tests = nixosTests.actual;
   };
 
