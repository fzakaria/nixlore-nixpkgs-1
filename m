From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release-checks: Remove workaround for 10 year old Nix bug
Date: Wed, 29 May 2024 10:00:40 +0000
Message-ID: <315580.patch.9dfc63b201e5@nixpkgs.nixlore.dev>
In-Reply-To: <315580@nixpkgs.nixlore.dev>
References: <315580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315580/commits/9dfc63b201e5f6f6176137a466f1bfeb3987b388
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug has been fixed 10 years ago, and the release checks seem to
build on my x86_64-linux machine without exploding.

https://github.com/NixOS/nix/pull/425
https://github.com/NixOS/nixpkgs/issues/5494
---
 pkgs/top-level/nixpkgs-basic-release-checks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
index ea1889090328..8d746001c5d6 100644
--- a/pkgs/top-level/nixpkgs-basic-release-checks.nix
+++ b/pkgs/top-level/nixpkgs-basic-release-checks.nix
@@ -12,7 +12,7 @@ pkgs.runCommand "nixpkgs-release-checks"
     export NIX_STORE_DIR=$TMPDIR/store
     export NIX_STATE_DIR=$TMPDIR/state
     export NIX_PATH=nixpkgs=$TMPDIR/barf.nix
-    opts=(--option build-users-group "")
+    opts=()
     nix-store --init
 
     echo 'abort "Illegal use of <nixpkgs> in Nixpkgs."' > $TMPDIR/barf.nix
