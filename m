From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] testers.lycheeLinkCheck: Clarify test data
Date: Mon, 27 May 2024 05:55:59 +0000
Message-ID: <315017.patch.6a668b71eec7@nixpkgs.nixlore.dev>
In-Reply-To: <315017@nixpkgs.nixlore.dev>
References: <315017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315017/commits/6a668b71eec7d2f2dce76975fa316ea81de3b88c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5acbed79ee55233dfb4e803473783a85bdbb5666)
---
 pkgs/tools/networking/lychee/tests/fail.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/lychee/tests/fail.nix b/pkgs/tools/networking/lychee/tests/fail.nix
index cd98dd383146..5a83814d3c44 100644
--- a/pkgs/tools/networking/lychee/tests/fail.nix
+++ b/pkgs/tools/networking/lychee/tests/fail.nix
@@ -3,7 +3,7 @@ let
   sitePkg = runCommand "site" { } ''
     dist=$out/dist
     mkdir -p $dist
-    echo "<html><body><a href=\"https://example.com/foo.html#butwhere\">foo</a></body></html>" > $dist/index.html
+    echo "<html><body><a href=\"https://example.com/foo.html#foos-missing-anchor\">foo</a></body></html>" > $dist/index.html
     echo "<html><body><a href=\".\">index</a></body></html>" > $dist/foo.html
   '';
 
@@ -16,6 +16,6 @@ let
 
 in
   runCommand "link-check-fail" { inherit failure; } ''
-    grep -F butwhere $failure/testBuildFailure.log >/dev/null
+    grep -F foos-missing-anchor $failure/testBuildFailure.log >/dev/null
     touch $out
   ''
