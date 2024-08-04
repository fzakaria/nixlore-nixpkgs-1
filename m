From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Sun, 04 Aug 2024 13:52:59 +0000
Message-ID: <331580.rc1703212531@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1701019369@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1701019369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1703212531
X-GitHub-Login: AndersonTorres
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

Now it was merged

https://github.com/rfjakob/earlyoom/commit/01d8a0e7f4a21d243633f1f7031d442dc28bce0c
