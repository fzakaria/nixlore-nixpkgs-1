From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_24: 2.24.11 -> 2.24.12
Date: Mon, 03 Feb 2025 21:17:36 +0000
Message-ID: <375820.c2632096655@nixpkgs.nixlore.dev>
In-Reply-To: <375820@nixpkgs.nixlore.dev>
References: <375820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375820#issuecomment-2632096655
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a breaking change that should not have been backported.

```
$ nix shell github:nixos/nixpkgs/d114ef52edf12ffd5f661d6f261ccaeb6be6c261#nix -c nix repl
Nix 2.24.11
Type :? for help.
nix-repl> :lf git+https://codeberg.org/xmobar/xmobar.git/?dir=nix 
Added 17 variables.

$ nix shell github:nixos/nixpkgs/8de6f7a8a9fad2d4ca40db678e8ca784c698c62b#nix -c nix repl
Nix 2.24.12
Type :? for help.
nix-repl> :lf git+https://codeberg.org/xmobar/xmobar.git/?dir=nix 
fatal: https://codeberg.org/xmobar/xmobar.git/?dir=nix/info/refs not valid: could not determine hash algorithm; is this a git repository?
warning: could not read HEAD ref from repo at 'https://codeberg.org/xmobar/xmobar.git/?dir=nix', using 'master'
fatal: https://codeberg.org/xmobar/xmobar.git/?dir=nix/info/refs not valid: could not determine hash algorithm; is this a git repository?
warning: could not update mtime for file '/home/USER/.cache/nix/gitv3/17017v3r39a0a79y2qdri66x4p8fa2fm8b4x149gsh2sc0d6azl3/refs/heads/master': changing modification time of '"/home/USER/.cache/nix/gitv3/17017v3r39a0a79y2qdri66x4p8fa2fm8b4x149gsh2sc0d6azl3/refs/heads/master"' (using `utimensat`): No such file or directory
fatal: Refusing to point HEAD outside of refs/
warning: could not update cached head 'master' for 'https://codeberg.org/xmobar/xmobar.git/?dir=nix'
error:
       … while fetching the input 'git+https://codeberg.org/xmobar/xmobar.git/?dir=nix'

       error: resolving Git reference 'master': revspec 'master' not found
```
