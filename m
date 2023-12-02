From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: add libthai
Date: Sat, 02 Dec 2023 09:49:13 +0000
Message-ID: <271170.c1837106236@nixpkgs.nixlore.dev>
In-Reply-To: <271170@nixpkgs.nixlore.dev>
References: <271170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271170#issuecomment-1837106236
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```
>nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
>```
`with import <nixpkgs>` means that you are using main version of nixpkgs (instead of the local one), which doesn't have libthai in appimage-run. But with `./package.nix` you are using the local version of immersed-vr, which also doesn't have libthai.

You are supposed to do `nix-build -A immersed-vr` from the root of your nixpkgs.
Alternatively:
```
nix-build -E 'with import <nixpkgs> {}; pkgs.immersed-vr' -I nixpkgs=path/to/your/nixpkgs
```
