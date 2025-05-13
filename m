From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-git-sh: Use full path for zsh
Date: Tue, 13 May 2025 12:42:16 +0000
Message-ID: <406743.patch.9d1e33930fb3@nixpkgs.nixlore.dev>
In-Reply-To: <406743@nixpkgs.nixlore.dev>
References: <406743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406743/commits/9d1e33930fb3f8b9e1591779f7a287424aba32c2
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-git-sh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index ef77e5f3c9de..7b1468af3ba1 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -13,6 +13,7 @@
   gnused,
   util-linux,
   xdg-utils,
+  zsh,
   unstableGitUpdater,
 }:
 
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
       -e "s,\bsed\b,${gnused}/bin/sed," \
       -e "s,\bxargs\b,${findutils}/bin/xargs," \
       -e "s,\bxdg-open\b,${xdg-utils}/bin/xdg-open," \
+      -e "s,\bzsh\b,${zsh}/bin/zsh," \
       -e "/display-message\|fzf-git-\$o-widget\|\burl=\|\$remote_url =~ /!s,\bgit\b,${git}/bin/git,g" \
       -e "s,__fzf_git=.*BASH_SOURCE.*,__fzf_git=$out/share/${pname}/fzf-git.sh," \
       -e "/__fzf_git=.*readlink.*/d" \
