From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Tue, 06 Aug 2024 14:32:42 +0000
Message-ID: <331580.rc1705651457@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1701019369@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1701019369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1705651457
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

> in Nixpkgs we just install everything under PREFIX

Fixed. Just that since `MANDIR` is concatenated with `PREFIX` (as you said, it's set to `$out`) so we still need an ugly `/../../..` to redirect it to an absolute `$man` path.
