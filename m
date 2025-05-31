From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxide-rs: 0.9.0+20241204.0.0 -> 0.12.0+20250604.0.0
Date: Sat, 31 May 2025 17:48:13 +0000
Message-ID: <403094.c2925500791@nixpkgs.nixlore.dev>
In-Reply-To: <403094@nixpkgs.nixlore.dev>
References: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094#issuecomment-2925500791
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pbsds thanks for double checking on your side. `ofborg` is at least consistent with the hash mismatch for `x86_64-linux` . Now we also see the same failure for `x86_64-darwin`
> 
> I can reproduce the incorrect hash were seeing in ofborg if I use `lix` to build this pkg:
> 
> ```
> $ nix-store --delete /nix/store/l108shc3lqvd1wgm7ll5f4jql80js4vb-source
> $ nix run nixpkgs#lix -- build .#oxide-rs.src
> error: hash mismatch in fixed-output derivation '/nix/store/a6p1lna7wsbz2lak65qwlnpys4hshga0-source.drv':
>          specified: sha256-4WPeK576/9F+GfcH4NReux4Ogmw0/tUSBpF76eNxQP8=
>             got:    sha256-MNev792o7JXYCt/gEDpfkMS3SMrKhs+8F3hmzcKVTGo=
> ```
> 
> Is `lix` being used by ofborg for a subset of the architectures?

A small follow up: I was able to produce similar behavior on `nix` cli as well. So this doesnt seem to be something thats `lix` specific or when mixing and matching the `lix` cli with the `nix` daemon.

I still need to dive into the workaround for `leaveDotGit`
