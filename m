From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssldump: 1.7 -> 1.8-unstable-2024-10-16; fix darwin
Date: Mon, 28 Oct 2024 16:47:14 +0000
Message-ID: <351841.rc1819407090@nixpkgs.nixlore.dev>
In-Reply-To: <351841.rc1819382836@nixpkgs.nixlore.dev>
References: <351841@nixpkgs.nixlore.dev> <351841.rc1819382836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351841#discussion_r1819407090
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssldump/default.nix b/pkgs/tools/networking/ssldump/default.nix
> @@ -30,9 +30,12 @@ stdenv.mkDerivation rec {
>      openssl
>    ];
>  
> -  prePatch = ''
> +  # fdatasync function prototype is needed for darwin as it exists but is not
> +  # declared in unistd.h

Fair enough. But this would become dead code after we bump the version anyway, so maybe we should just do that? There have been a bunch of fixes since the last tag. Or we could just fetch the commit patch, which will at least fail appropriately when it’s due for removal.
