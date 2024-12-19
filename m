From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-powerlevel10k: add upstream patch to compile with gcc14
Date: Thu, 19 Dec 2024 15:28:18 +0000
Message-ID: <366575.patch.26964e0655ef@nixpkgs.nixlore.dev>
In-Reply-To: <366575@nixpkgs.nixlore.dev>
References: <366575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366575/commits/26964e0655ef866ad21a97f3846d946f7fd7ec36
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-powerlevel10k/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
index 574e1f966b27..9474577c628a 100644
--- a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
+++ b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   replaceVars,
+  fetchpatch,
   gitstatus,
   bash,
 }:
@@ -19,6 +20,16 @@ let
       rev = "refs/tags/v${version}";
       hash = "sha256-mVfB3HWjvk4X8bmLEC/U8SKBRytTh/gjjuReqzN5qTk=";
     };
+
+    patches = (oldAtttrs.patches or [ ]) ++ [
+      # remove when bumped to 1.5.5
+      (fetchpatch {
+        url = "https://github.com/romkatv/gitstatus/commit/62177e89b2b04baf242cd1526cc2661041dda0fb.patch";
+        sha256 = "sha256-DSRYRV89MLR/Eh4MFsXpDKH1xJiAWyJgSqmfjDTXhtU=";
+        name = "drop-Werror.patch";
+      })
+    ];
+
   });
 in
 stdenv.mkDerivation rec {
