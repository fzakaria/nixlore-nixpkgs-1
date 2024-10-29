From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix darwin / clang
Date: Tue, 29 Oct 2024 07:41:39 +0000
Message-ID: <351820.rc1820277586@nixpkgs.nixlore.dev>
In-Reply-To: <351820.rc1820264593@nixpkgs.nixlore.dev>
References: <351820@nixpkgs.nixlore.dev> <351820.rc1820264593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351820#discussion_r1820277586
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bb/default.nix b/pkgs/applications/misc/bb/default.nix
> @@ -9,19 +9,24 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # add / update include files to get function prototypes
> +    ./included-files-updates.diff
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook ];

yes, without it the configure script fails
```
checking whether the C compiler (clang  ) works... no
configure: error: installation or configuration problem: C compiler cannot create executables.
```
https://hydra.nixos.org/build/273786787/log/tail

the old configure creates a `main` function without a return type or something which causes clang to error out, but when the configure script is regenerated it is fixed.

note that this is also needed for gcc14 as
```
nix-build -E 'with import ./.{}; bb.override { stdenv = gcc14Stdenv; }
```
will break on master without `autoreconfHook`.
