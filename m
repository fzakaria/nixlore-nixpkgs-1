From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] flutter: Specify commit date for fake SDK repository
Date: Sun, 22 Oct 2023 18:48:39 +0000
Message-ID: <262789.patch.ec0c30d6d7b6@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789/commits/ec0c30d6d7b651ebe0546a68e8904ffafba7ef3e
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index a02c9bb8d114..1f732f81476a 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -49,7 +49,9 @@ let
         # expected to fail completely. A blank repository needs to be created.
         if [ ! -d .git ]; then
           git init -b nixpkgs
-          GIT_AUTHOR_NAME=Nixpkgs GIT_COMMITTER_NAME=Nixpkgs GIT_AUTHOR_EMAIL= GIT_COMMITTER_EMAIL= \
+          GIT_AUTHOR_NAME=Nixpkgs GIT_COMMITTER_NAME=Nixpkgs \
+          GIT_AUTHOR_EMAIL= GIT_COMMITTER_EMAIL= \
+          GIT_AUTHOR_DATE='1/1/1970 00:00:00 +0000' GIT_COMMITTER_DATE='1/1/1970 00:00:00 +0000' \
             git commit --allow-empty -m "Initial commit"
           (. '${../../../build-support/fetchgit/deterministic-git}'; make_deterministic_repo .)
         fi
