From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnvBubblewrap: Fix ignoring
Date: Mon, 26 Aug 2024 23:47:45 +0000
Message-ID: <337591.patch.771e3a853c5d@nixpkgs.nixlore.dev>
In-Reply-To: <337591@nixpkgs.nixlore.dev>
References: <337591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337591/commits/771e3a853c5d0ee03491135c966beff3cb15781a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://stackoverflow.com/a/15394738

`printf '%s\0' "${myarray[@]}" | grep -F -x -z -- 'myvalue'` from
https://stackoverflow.com/a/47541882 didn't work, got a
`bwrap: Can't bind mount /oldroot/home/artturin/dotfiles on /newroot/etc/nixos/: Unable to mount source on destination: No such file or directory`

Fixes https://www.github.com/NixOS/nixpkgs/issues/332481

`[[ ! "${ignored[@]}" =~ "$dir" ]];` - so, problem is here, when we compare `/sbin` with `/s`, `/s` directory is false positively ignored.`
---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 398a99e80e8c..757b1c331fb4 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -184,7 +184,7 @@ let
     # loop through all directories in the root
     for dir in /*; do
       # if it is a directory and it is not ignored
-      if [[ -d "$dir" ]] && [[ ! "''${ignored[@]}" =~ "$dir" ]]; then
+      if [[ -d "$dir" ]] && [[ ! "''${ignored[*]}" =~ " $dir " ]]; then
         # add it to the mount list
         auto_mounts+=(--bind "$dir" "$dir")
       fi
