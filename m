From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etc-overlay: fix chmod call in activation script
Date: Tue, 14 Jan 2025 15:38:16 +0000
Message-ID: <373712.rc1915071300@nixpkgs.nixlore.dev>
In-Reply-To: <373712.rc1915027718@nixpkgs.nixlore.dev>
References: <373712@nixpkgs.nixlore.dev> <373712.rc1915027718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373712#discussion_r1915071300
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -268,10 +268,10 @@ in
> [...]
>              ${lib.optionalString config.system.etc.overlay.mutable ''
>                # These directories are usually created in initrd,
> -              # but we need to create them here when we didn't we're called directly,
> +              # but we need to create them here when we're called directly,
>                # for instance by nixos-enter
>                mkdir --parents /.rw-etc/upper /.rw-etc/work
> -              chmod --recursive 0755 /.rw-etc
> +              chmod 0755 /.rw-etc /.rw-etc/upper /.rw-etc/work

Yes.

The recursive `chmod` makes ssh secret keys world-readable, which causes `sshd` refuse to (re)start.

https://github.com/NixOS/nixpkgs/issues/373691 - nixos/modules/system/etc/etc.nix: chmod --recursive 0755 /.rw-etc should not be recursive? breaks ssh
