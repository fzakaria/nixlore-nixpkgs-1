From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hopengpg-tools: Unmark broken
Date: Tue, 19 Dec 2023 19:50:49 +0000
Message-ID: <275414.c1863384259@nixpkgs.nixlore.dev>
In-Reply-To: <275414@nixpkgs.nixlore.dev>
References: <275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275414#issuecomment-1863384259
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regenerating doesn't work for me :(

```
[motiejus@fwminex:~/code/nixpkgs]$ maintainers/scripts/haskell/regenerate-hackage-packages.sh
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 2 paths will be fetched (2.43 MiB download, 15.92 MiB unpacked):
  /nix/store/7h0wrvl3ckgx2hc5460mjja3w7jijq6i-cabal2nix-unstable-2023-11-02
  /nix/store/2572jl8vhhimwcdy0rj5qq230l4ynw4z-distribution-nixpkgs-1.7.0.1-data
copying path '/nix/store/2572jl8vhhimwcdy0rj5qq230l4ynw4z-distribution-nixpkgs-1.7.0.1-data' from 'https://cache.nixos.org'...
copying path '/nix/store/7h0wrvl3ckgx2hc5460mjja3w7jijq6i-cabal2nix-unstable-2023-11-02' from 'https://cache.nixos.org'...
maintainers/scripts/haskell/regenerate-hackage-packages.sh: line 71: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): No such file or directory
Obtaining Hackage data …
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/cbz1ki2rngmdgyz8fsg395inxsvsldy0-unpacked-cabal-hashes.drv
this path will be fetched (65.43 MiB download, 66.95 MiB unpacked):
  /nix/store/87bg2gniirfrz4qr1lfiw9iyb6dq07v6-all-cabal-hashes-def4ad9.tar.gz
copying path '/nix/store/87bg2gniirfrz4qr1lfiw9iyb6dq07v6-all-cabal-hashes-def4ad9.tar.gz' from 'https://cache.nixos.org'...
building '/nix/store/cbz1ki2rngmdgyz8fsg395inxsvsldy0-unpacked-cabal-hashes.drv'...
Generating compiler configuration …
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Running hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix …
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
hackage2nix: /home/motiejus/code/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix: withFile: invalid argument (cannot encode character '\8211')

[motiejus@fwminex:~/code/nixpkgs]$ git diff --stat
 pkgs/development/haskell-modules/hackage-packages.nix | 321918 +---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 1 file changed, 1 insertion(+), 321917 deletions(-)
```

Is it because my system is on flakes, or is it a red herring?
