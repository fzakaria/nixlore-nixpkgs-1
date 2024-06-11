From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/tests/release.nix: make pure
Date: Tue, 11 Jun 2024 01:59:15 +0000
Message-ID: <318942.patch.b8f3f7984c24@nixpkgs.nixlore.dev>
In-Reply-To: <318942@nixpkgs.nixlore.dev>
References: <318942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318942/commits/b8f3f7984c242b4dce0c47ffe21005cbda939bf1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 013e398b0fbd51ef36930a91284156241300d38c)
---
 lib/tests/release.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 1447e8817091..ea6263ebf014 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -24,7 +24,10 @@ in
       #
       #   https://github.com/NixOS/nixpkgs/issues/272591
       #
-      [(import ../../pkgs/test/release {})]
+      [(import ../../pkgs/test/release {
+        inherit pkgs;
+        pkgs-path = pkgs.path;
+      })]
     ;
 
   }
