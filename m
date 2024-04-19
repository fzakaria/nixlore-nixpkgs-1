From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Fri, 19 Apr 2024 18:01:13 +0000
Message-ID: <305132.rc1572729566@nixpkgs.nixlore.dev>
In-Reply-To: <305132.rc1572641751@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.rc1572641751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1572729566
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,403 @@
> [...]
> +      description = ''
> +        Configuration options used by Filesender.
> +        See [](https://docs.filesender.org/filesender/v2.0/admin/configuration/)
> +        for available options.
> +      '';
> +    };
> +
> +    simpleSamlPhp = mkOption {

Why? Wouldn't it be possible to have a module which "adds" SimpleSAMLphp to (potentially multiple) `phpfpm`'s and `virtualHost`'s? This way it can be reused if some other PHP service requires it.
