From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] workflows/eval-aliases: remove unused args
Date: Wed, 14 May 2025 09:02:24 +0000
Message-ID: <406982.patch.41646271eaaa@nixpkgs.nixlore.dev>
In-Reply-To: <406982@nixpkgs.nixlore.dev>
References: <406982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406982/commits/41646271eaaafb5d97c21faf65dfd49d7510da13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are already set by cachix/install-nix-action.

(cherry picked from commit 3039dc2000530252191e961344eaf59adb5cf56f)
---
 .github/workflows/eval-aliases.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval-aliases.yml b/.github/workflows/eval-aliases.yml
index d3561468e9f0..7f9b658081f1 100644
--- a/.github/workflows/eval-aliases.yml
+++ b/.github/workflows/eval-aliases.yml
@@ -29,7 +29,7 @@ jobs:
           extra_nix_config: sandbox = true
 
       - name: Ensure flake outputs on all systems still evaluate
-        run: nix --experimental-features 'nix-command flakes' flake check --all-systems --no-build ./nixpkgs
+        run: nix flake check --all-systems --no-build ./nixpkgs
 
       - name: Query nixpkgs with aliases enabled to check for basic syntax errors
         run: |
