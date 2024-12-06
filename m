From: "Dave Aitken" <actionshrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runner: use bashInteractive instead of bash (#339875)
Date: Fri, 06 Dec 2024 05:41:56 +0000
Message-ID: <362312.patch.1eac1a443209@nixpkgs.nixlore.dev>
In-Reply-To: <362312@nixpkgs.nixlore.dev>
References: <362312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362312/commits/1eac1a443209c627f7de07206438885a19c10b95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some github actions that use `bash` expect interactive features to be available. One such action is the [use-nix-shell](https://github.com/rrbutani/use-nix-shell-action) action. I couldn't find a way to override this even with `cfg.extraPackages`, due to the way the path is ordered.

(cherry picked from commit 8c39875ae3f7a7d88f59051c352e0e4f702e5d80)
---
 .../services/continuous-integration/github-runner/service.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index ab2ebb7a498d..e3a926db8b25 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -52,7 +52,7 @@ with lib;
       } // cfg.extraEnvironment;
 
       path = (with pkgs; [
-        bash
+        bashInteractive
         coreutils
         git
         gnutar
