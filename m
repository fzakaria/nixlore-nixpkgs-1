From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] changelogging: init at 0.7.0
Date: Sun, 02 Feb 2025 17:57:07 +0000
Message-ID: <372645.rc1938545098@nixpkgs.nixlore.dev>
In-Reply-To: <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
References: <372645@nixpkgs.nixlore.dev> <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372645#discussion_r1938545098
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changelogging/package.nix b/pkgs/by-name/ch/changelogging/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-orTUCBHacD0MQNfhOUWdh9RxT/9YNvgfCHFDr2eNQic=";
> +  };
> +
> +  cargoHash = "sha256-aV0Jf/szJq4x6590WPLG8ctB7CR6k+yiR69GcEcbPhI=";
> +

Can we add an automatic package update script using `nix-update`? See [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates). Try to manually test it by first manually decreasing the version and running `nix-shell maintainers/scripts/update.nix --argstr package <package_name>`.
```suggestion

  passthru.updateScript = nix-update-script { };
```
