From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] readline: Get rid of temporary patch downgrade #280145 on staging-23.11
Date: Thu, 11 Jan 2024 00:01:39 +0000
Message-ID: <280149.patch.0d807a51c444@nixpkgs.nixlore.dev>
In-Reply-To: <280149@nixpkgs.nixlore.dev>
References: <280149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280149/commits/0d807a51c4440bbd2402a9d7ef27bbdc9f49747d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Companion to #280145 reverting it on `staging-23.11`. On staging
`staging-23.11` we are on `readline-8.2p7`, not `readline-8.2p1`, and we
can use the never version of the patch.

This reverts commit cd76713d42c93b125e4b935e9e3a133754056d90.
---
 pkgs/development/libraries/readline/8.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
index 274938145ccd..72e3370576e7 100644
--- a/pkgs/development/libraries/readline/8.2.nix
+++ b/pkgs/development/libraries/readline/8.2.nix
@@ -54,9 +54,9 @@ stdenv.mkDerivation rec {
     })
     (fetchpatch {
       name = "0003-fd_set.patch";
-      url = "https://github.com/msys2/MINGW-packages/raw/90e7536e3b9c3af55c336d929cfcc32468b2f135/mingw-w64-readline/0003-fd_set.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/35830ab27e5ed35c2a8d486961ab607109f5af50/mingw-w64-readline/0003-fd_set.patch";
       stripLen = 1;
-      hash = "sha256-MlsX5JYp1PHD25uuVnDKJWEquegUN3dkj9fhjQX51/M=";
+      hash = "sha256-UiaXZRPjKecpSaflBMCphI2kqOlcz1JkymlCrtpMng4=";
     })
     (fetchpatch {
       name = "0004-locale.patch";
