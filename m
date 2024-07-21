From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iso image with systemd stage1 fails to boot due to nonexistent `/dev/root`
Date: Sun, 21 Jul 2024 22:59:43 +0000
Message-ID: <327187.c2241803353@nixpkgs.nixlore.dev>
In-Reply-To: <327187@nixpkgs.nixlore.dev>
References: <327187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327187#issuecomment-2241803353
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing the same issue but via nix-community/nixos-images#258.

full contents of `fstab`:

```
tmpfs / tmpfs x-initrd.mount,mount=0755 0 0
/dev/root /iso auto x-initrd.mount 0 0
/iso/nix-store.squashfs /nix/.ro-store squashfs x-initrd.mount,loop 0 0
tmpfs /nix/.rw-store tmpfs x-initrd.mount,mode=0755 0 0
overlay /nix/store overlay x-initrd.mount,lowerdir=/nix/.ro-store,upperdir=/nix/.rw-store/store,workdir=/nix/.rw-store/work 0 0
```
