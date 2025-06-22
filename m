From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: fix comparing to null in getLabels
Date: Sun, 22 Jun 2025 19:41:43 +0000
Message-ID: <419076.patch.f7af8220be53@nixpkgs.nixlore.dev>
In-Reply-To: <419076@nixpkgs.nixlore.dev>
References: <419076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419076/commits/f7af8220be5384452c85ccd82cef1ca9394f4322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check if `to` is null _before_ comparing it to `rebuildCount`.

(cherry picked from commit 7c7009a3da024b6a8380fc089c1ee78f3d29b181)
---
 ci/eval/compare/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
index d34299ca4654..5dcb97e97535 100644
--- a/ci/eval/compare/utils.nix
+++ b/ci/eval/compare/utils.nix
@@ -176,7 +176,7 @@ rec {
       lib.mapAttrsToList (
         kernel: rebuildCount:
         let
-          range = from: to: from <= rebuildCount && (rebuildCount <= to || to == null);
+          range = from: to: from <= rebuildCount && (to == null || rebuildCount <= to);
         in
         lib.mapAttrs' (number: lib.nameValuePair "10.rebuild-${kernel}: ${number}") {
           "0" = range 0 0;
