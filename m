From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regolith: init at 1.5.1
Date: Sun, 19 Jan 2025 07:55:59 +0000
Message-ID: <374961.rc1921493822@nixpkgs.nixlore.dev>
In-Reply-To: <374961.patch.e48e51ee81b3@nixpkgs.nixlore.dev>
References: <374961@nixpkgs.nixlore.dev> <374961.patch.e48e51ee81b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374961#discussion_r1921493822
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regolith/package.nix b/pkgs/by-name/re/regolith/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "regolith";
> +  version = "1.5.1";
> +
> +  src = fetchFromGitHub {

Can we add an automatic package update script using `nix-update`? See [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates). Try to manually test it by first manually decreasing the version and running `nix-shell maintainers/scripts/update.nix --argstr package <package_name>`.
```nix
passthru.updateScript = nix-update-script { };
```
