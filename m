From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Tue, 04 Mar 2025 20:44:40 +0000
Message-ID: <386768.rc1980202047@nixpkgs.nixlore.dev>
In-Reply-To: <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1980202047
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -50,38 +50,24 @@ rustPlatform.buildRustPackage rec {
> [...]
>      unzip
> -    vmlinux-to-elf
>      xz
>      zlib
> -    zstd
> -    _7zz
> -  ] ++ lib.optionals enableUnfree [ unrar ];
> +  ];

```suggestion
  preCheck = ''
    export NIX_BUILD_CORES=1 # Suspected race condition
  '';

```
