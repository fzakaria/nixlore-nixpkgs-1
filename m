From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Sat, 01 Mar 2025 11:06:35 +0000
Message-ID: <385497.c2692146538@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-2692146538
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peeps over in #385679 are having display manager login issues too, strangely seems to not drop them into a TTY as it does for us on this thread, might be a change over than kmscon or two different issues?

System metadata for broken generation:
```bash
~ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4-davert, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/[USERNAME]/.config/nix/nix.conf:/home/[USERNAME]/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/[USERNAME]/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/[USERNAME]/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/[USERNAME]/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xdzz87c643rb9p7qy7nci7m1rhrf2z32-lix-2.91.1/share`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`
```

System metadata for previous working generation from day before:
```bash
~ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/qc7n2v5yl42m2wq59f59ly6igiwljh11-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4-davert, NixOS, 25.05 (Warbler), 25.05.20250221.32fb99b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/[USERNAME]/.config/nix/nix.conf:/home/[USERNAME]/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/[USERNAME]/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/[USERNAME]/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/[USERNAME]/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xdzz87c643rb9p7qy7nci7m1rhrf2z32-lix-2.91.1/share`
 - nixpkgs: `/nix/store/qc7n2v5yl42m2wq59f59ly6igiwljh11-source`
```
