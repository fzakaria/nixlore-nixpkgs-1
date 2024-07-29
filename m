From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Mon, 29 Jul 2024 07:54:38 +0000
Message-ID: <330473.rc1694763207@nixpkgs.nixlore.dev>
In-Reply-To: <330473.patch.37014e4ccf57@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.patch.37014e4ccf57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1694763207
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    let
> +      configFile =
> +        if lib.isDerivation configDefH || builtins.isPath configDefH then
> +          configDefH
> +        else
> +          writeText "config.def.h" configDefH;
> +    in
> +    lib.optionalString withCustomConfigDefH "cp ${configFile} config.def.h";

What is the reason for this change away from conf argument? Wouldn't it make more sense to keep only conf, but copy it to `config.h` instead of `config.def.h`? To really override the config every time, not only if the source doesn't have config.h.
