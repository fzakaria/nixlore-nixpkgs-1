From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Wed, 19 Jun 2024 12:46:09 +0000
Message-ID: <318068.rc1646141927@nixpkgs.nixlore.dev>
In-Reply-To: <318068.rc1641609694@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.rc1641609694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1646141927
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    '';
> +  };
> +
> +  # copy the frontend static resources to final build directory
> +  # Also modify tauri.conf.json so that it expects the resources at the new location
> +  postPatch = ''
> +    mkdir -p frontend
> +    cp -r ${frontend}/* frontend

The `${var}` syntax is semantically different to `$var`

`${var}` means that Nix will substitute the variable during evaluation time and as you use `rec` here it will always be the attribute in this file.

`$var` is just the notation to let Bash substitute the variable, so its scope won't be the this nix file, but rather the (environment) variables set by stdenv.

The reason this is important is that `$var` will always have the actual final value of `var` while `${var}` (assuming rec is used) will only have the initial value.
