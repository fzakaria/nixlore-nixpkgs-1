From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: Make Bash a runtime dependency to fix clear-docker-cache.
Date: Tue, 20 May 2025 16:48:05 +0000
Message-ID: <409120.patch.aa80667f8192@nixpkgs.nixlore.dev>
In-Reply-To: <409120@nixpkgs.nixlore.dev>
References: <409120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409120/commits/aa80667f8192f2da8455e618c800dfdc86bc9fb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f26dd733675b8d376abaedca3f4de90cf0d55af6)
---
 pkgs/by-name/gi/gitlab-runner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index e3a8ae182f97..1d678cfc2756 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
   vendorHash = "sha256-1MwHss76apA9KoFhEU6lYiUACrPMGYzjhds6nTyNuJI=";
 
   # For patchShebangs
-  nativeBuildInputs = [ bash ];
+  buildInputs = [ bash ];
 
   patches = [
     ./fix-shell-path.patch
