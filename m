From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Thu, 14 Mar 2024 11:02:17 +0000
Message-ID: <291640.c1997181117@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#issuecomment-1997181117
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell, looks like something related to .NET is actually broken in upstream Nixpkgs, not sure why binary cache is fine though.

System information
```
; nix show-config sandbox
true
; git rev-parse HEAD
bd5ddf2c6bfafff031edf80221e1ee94e86ca10a
; git status
On branch master
Your branch is up to date with 'origin/master'.

nothing to commit, working tree clean
; system_profiler SPSoftwareDataType
Software:

    System Software Overview:

      System Version: macOS 14.2.1 (23C71)
      Kernel Version: Darwin 23.2.0
      Boot Volume: Macintosh HD
      Boot Mode: Normal
      Computer Name: ryu
      User Name: Ivan Trubach (tie)
      Secure Virtual Memory: Enabled
      System Integrity Protection: Enabled
```
```
; nix build --verbose --file . jellyfin
this path will be fetched (10.93 MiB download, 43.05 MiB unpacked):
  /nix/store/znamd3abcaszf0p8xdin9g8y16jk1nsg-jellyfin-10.8.13
copying path '/nix/store/znamd3abcaszf0p8xdin9g8y16jk1nsg-jellyfin-10.8.13' from 'https://cache.nixos.org'...
; ./result/bin/jellyfin --help
```
Works when jellyfin is fetched from binary cache.

But then
```
; nix build --file . --rebuild jellyfin
error: derivation '/nix/store/1ljiqchsj7flkgzsc0063n54nb40av9k-jellyfin-10.8.13.drv' may not be deterministic: output '/nix/store/znamd3abcaszf0p8xdin9g8y16jk1nsg-jellyfin-10.8.13' differs
```
and to confirm:
```
; nix store delete /nix/store/znamd3abcaszf0p8xdin9g8y16jk1nsg-jellyfin-10.8.13
1 store paths deleted, 43.02 MiB freed
; nix build --file . --offline jellyfin
; ./result/bin/jellyfin 
zsh: killed     ./result/bin/jellyfin
```
Edit: works fine when rebuilding with sandbox **disabled**. I guess macOS builders don’t have sandbox enabled? That would be weird but not unexpected.
