From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] darcs-to-git: add passthru.updateScript
Date: Sat, 17 Feb 2024 21:38:22 +0000
Message-ID: <289621.patch.281746bda2b6@nixpkgs.nixlore.dev>
In-Reply-To: <289621@nixpkgs.nixlore.dev>
References: <289621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289621/commits/281746bda2b6a205a4d9e1d31de2d096f8357937
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/darcs-to-git/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/darcs-to-git/default.nix b/pkgs/applications/version-management/darcs-to-git/default.nix
index 2e8ea53cc0b1..5a17c939652c 100644
--- a/pkgs/applications/version-management/darcs-to-git/default.nix
+++ b/pkgs/applications/version-management/darcs-to-git/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, ruby, gnugrep, diffutils, git, darcs }:
+{ lib, stdenv, fetchFromGitHub, ruby, gnugrep, diffutils, git, darcs, unstableGitUpdater }:
 
 stdenv.mkDerivation {
   pname = "darcs-to-git";
@@ -72,6 +72,8 @@ stdenv.mkDerivation {
     rm -rf "$darcs_repos" "$git_repos" "$test_home"
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Converts a Darcs repository into a Git repository";
     homepage = "http://www.sanityinc.com/articles/converting-darcs-repositories-to-git";
