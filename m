From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:17:34 +0000
Message-ID: <311795.rc1648523204@nixpkgs.nixlore.dev>
In-Reply-To: <311795.r2131922338@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.r2131922338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648523204
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files.nix b/pkgs/stdenv/freebsd/bootstrap-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +        ${fixups}
> +
> +        rm .nix-socket
> +        ${packCmd}
> +      '');
> +    nar-all = pack-all "$nix_store --dump . | xz -9 -T $NIX_BUILD_CORES >$out";
> +    tar-all = pack-all "XZ_OPT=\"-9 -T $NIX_BUILD_CORES\" tar cJf $out .";

i think there are some more flags needed so the tarball is reproducible

https://github.com/NixOS/nixpkgs/blob/ed0af8c19f55bede71dc9c2002185cf228339901/pkgs/stdenv/linux/make-bootstrap-tools.nix#L203
