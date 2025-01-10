From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 12:40:23 +0000
Message-ID: <287852.rc1910325214@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1909185656@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1909185656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1910325214
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,141 @@
> [...]
> +          ] if ;
> +
> +      MAIN: deploy-me
> +    '',
> +    ...
> +  }@attrs:
> +  let
> +    deployScript = writeText "deploy-me.factor" finalAttrs.deployScriptText;

This does not work here. I am not entirely sure why but may have to do with defining the attrSet to `overrideAttrs` at this point and not the original `drvArgs`. It would be a nuissance to change that. So, I kept it as it is.
