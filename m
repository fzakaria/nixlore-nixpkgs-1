From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-c-common: Mark big-endian platforms as unsupported
Date: Tue, 15 Jul 2025 16:05:16 +0000
Message-ID: <425407.rc2207929875@nixpkgs.nixlore.dev>
In-Reply-To: <425407.patch.c7801e49b128@nixpkgs.nixlore.dev>
References: <425407@nixpkgs.nixlore.dev> <425407.patch.c7801e49b128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425407#discussion_r2207929875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-autoconf.nix b/pkgs/tools/package-management/nix/common-autoconf.nix
> @@ -72,7 +72,11 @@ in
> [...]
>    enableDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
>    enableStatic ? stdenv.hostPlatform.isStatic,
> -  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
> +  withAWS ?
> +    lib.meta.availableOn stdenv.hostPlatform aws-c-common
> +    && !enableStatic
> +    && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
> +  aws-c-common,

This `aws-c-common` is only here to support the `withAWS` default. That's ok.
