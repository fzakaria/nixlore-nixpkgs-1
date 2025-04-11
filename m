From: "Hellseher" <Hellseher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Fri, 11 Apr 2025 10:59:31 +0000
Message-ID: <395169.c2796575953@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2796575953
X-GitHub-Login: Hellseher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on M3:
```
bash-3.2$ echo "MacOS version $(sw_vers -productVersion)"; emacs
MacOS version 15.4
dyld[18346]: Library not loaded: /nix/store/0hsjs6m97nw5zyhagddwkbryafk2fmy9-libgccjit-13.3.0/lib/libgccjit.0.dylib
  Referenced from: <56DA5733-37A2-3468-A8ED-644D75621A3B> /nix/store/zqwpvgag46k73fyvg0i9rzjaykqwgh12-emacs-30.0.91/bin/emacs-30.0.91
  Reason: tried: '/nix/store/0hsjs6m97nw5zyhagddwkbryafk2fmy9-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '/nix/store/0hsjs6m97nw5zyhagddwkbryafk2fmy9-libgccjit-13.3.0/lib'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/0hsjs6m97nw5zyhagddwkbryafk2fmy9-libgccjit-13.3.0/lib/libgccjit.0.dylib' (no such file), '/nix/store/0hsjs6m97nw5zyhagddwkbryafk2fmy9-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '/nix/store/0hsjs6m97nw5zyhagddwkbryafk2fmy9-libgccjit-13.3.0/lib'), '/usr/local/lib/libgccjit.0.dylib' (no such file), '/usr/lib/libgccjit.0.dylib' (no such file, not in dyld cache)
Abort trap: 6
```
