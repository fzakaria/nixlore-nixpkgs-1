From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: Fix some unstableGitUpdater users
Date: Thu, 09 May 2024 06:49:17 +0000
Message-ID: <309375.rc1595038909@nixpkgs.nixlore.dev>
In-Reply-To: <309375.rc1594976285@nixpkgs.nixlore.dev>
References: <309375@nixpkgs.nixlore.dev> <309375.rc1594976285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309375#discussion_r1595038909
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix

https://github.com/NixOS/nixpkgs/pull/278799, apparently waiting for the package maintainer to resolve an issue with it.

Edit: Running the script would attempt a bump just fine:
```diff
diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index db85d405f8c5..e7d414743bad 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "slade";
-  version = "3.2.4-unstable-2023-09-30";
+  version = "3.2.5a-unstable-2024-04-24";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "d05af4bd3a9a655dfe17d02760bab3542cc0b909";
-    sha256 = "sha256-lzTSE0WH+4fOad9E/pL3LDc4L151W0hFEmD0zsS0gpQ=";
+    rev = "7a655731af2346b8d4d87c15a857b3563ef8157f";
+    sha256 = "sha256-LonKm9u+nTmT1GgpOWCkaZBNaO9B3PE+kTUs1xW1qCU=";
   };
 
   postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
```
