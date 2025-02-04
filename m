From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Tue, 04 Feb 2025 19:50:13 +0000
Message-ID: <379376.rc1941801788@nixpkgs.nixlore.dev>
In-Reply-To: <379376.rc1941752286@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.rc1941752286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1941801788
X-GitHub-Login: Tert0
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

> Packages found in the name-based structure are automatically included, without needing to be added to all-packages.nix. However if the implicit attribute defaults need to be changed for a package, this [must still be declared in all-packages.nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults).

(Source: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)

You can use `buildGo123Module` directly in `package.nix` without manually passing it from `all-packages.nix`
