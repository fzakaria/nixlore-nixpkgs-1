From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Wed, 20 Nov 2024 13:47:26 +0000
Message-ID: <308515.rc1850347791@nixpkgs.nixlore.dev>
In-Reply-To: <308515.rc1812139961@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev> <308515.rc1812139961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#discussion_r1850347791
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyra-cursors/package.nix b/pkgs/by-name/ly/lyra-cursors/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  selectedStyles =
> +    if (styles == [ ]) then
> +      validStyles
> +    else
> +      let unknown = lib.subtractLists validStyles styles; in
> +      if (unknown != [ ]) then
> +        throw "Unknown style(s): ${lib.concatStringsSep " " unknown}"
> +      else styles;

It definitely shouldn’t use the name `styles` since that’s a plausible package name that might end up in Nixpkgs in future and break the default here. Generally speaking if people are going to want only a subset of styles I think it makes more sense to split this into multiple outputs or multiple packages and offer a package that combines them all.
