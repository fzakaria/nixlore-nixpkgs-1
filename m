From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.pinboard-notes-backup: drop incorrect override
Date: Sat, 15 Feb 2025 15:30:16 +0000
Message-ID: <382342.patch.8bf2392fbb3e@nixpkgs.nixlore.dev>
In-Reply-To: <382342@nixpkgs.nixlore.dev>
References: <382342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382342/commits/8bf2392fbb3e91a3a3a987ec511e574f35f9d845
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2648957908
https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2649633753
https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2652487818
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7614e7c66e5c..763ad8f4f0c6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2585,9 +2585,6 @@ self: super: {
   # libfuse3 fails to mount fuse file systems within the build environment
   libfuse3 = dontCheck super.libfuse3;
 
-  # Bogus constraint on tls (<2.0)
-  pinboard-notes-backup = doJailbreak super.pinboard-notes-backup;
-
   # Merged upstream, but never released. Allows both intel and aarch64 darwin to build.
   # https://github.com/vincenthz/hs-gauge/pull/106
   gauge = appendPatch (pkgs.fetchpatch {
