From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/top-level/config.nix: nixfmt, declare options
Date: Thu, 01 Aug 2024 19:34:31 +0000
Message-ID: <330753.rc1700722380@nixpkgs.nixlore.dev>
In-Reply-To: <330753.patch.d65c92e966c5@nixpkgs.nixlore.dev>
References: <330753@nixpkgs.nixlore.dev> <330753.patch.d65c92e966c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330753#discussion_r1700722380
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -145,7 +145,7 @@ let
>    #   allowNonSource = false;
>    #   allowNonSourcePredicate = with pkgs.lib.lists; pkg: !(any (p: !p.isSource && p != lib.sourceTypes.binaryFirmware) pkg.meta.sourceProvenance);
>    # }
> -  allowNonSourcePredicate = config.allowNonSourcePredicate or (x: false);
> +  allowNonSourcePredicate = config.allowNonSourcePredicate;

```suggestion
  inherit (config) allowNonSourcePredicate;
```
