From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Thu, 15 Aug 2024 20:19:19 +0000
Message-ID: <331580.rc1718945579@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1701019369@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1701019369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1718945579
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -24,22 +23,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    installShellFiles
> -    pandoc
> -  ];
> +  nativeBuildInputs = lib.optionals withManpage [ pandoc ];
>  
>    makeFlags = [
>      "VERSION=${finalAttrs.version}"
> +    "DESTDIR=${placeholder "out"}"

> I forgot that PREFIX should not be propagated. Here is another patch sent upstream:
> 
> [rfjakob/earlyoom#324](https://github.com/rfjakob/earlyoom/pull/324)

Writing makefile manually is hard. :cry:
