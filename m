From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fzf-git-sh: add updateScript
Date: Wed, 23 Apr 2025 16:04:37 +0000
Message-ID: <401167.patch.6be8ae0525fe@nixpkgs.nixlore.dev>
In-Reply-To: <401167@nixpkgs.nixlore.dev>
References: <401167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401167/commits/6be8ae0525fe0675df55729aee7984add32a9bc5
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-git-sh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index 1494216f03e4..cda761d9f11d 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -14,6 +14,7 @@
   tmux,
   util-linux,
   xdg-utils,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +56,8 @@ stdenv.mkDerivation rec {
     install -D fzf-git.sh $out/share/${pname}/fzf-git.sh
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     homepage = "https://github.com/junegunn/fzf-git.sh";
     description = "Bash and zsh key bindings for Git objects, powered by fzf";
