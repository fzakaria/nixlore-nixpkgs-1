From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Wed, 05 Feb 2025 09:40:24 +0000
Message-ID: <379376.rc1942540441@nixpkgs.nixlore.dev>
In-Reply-To: <379376.rc1941752286@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.rc1941752286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1942540441
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4689,6 +4689,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  plakar = callPackage ../by-name/pl/plakar/package.nix {
> +    buildGoModule = buildGo123Module;
> +  };
> +

As [explained in the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults), keeping `buildGoModule` as the interface and overriding it to `buildGo123Module` in `all-packages.nix` is the way to go.
