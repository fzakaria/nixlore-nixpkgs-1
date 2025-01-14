From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-libpq: fix build
Date: Tue, 14 Jan 2025 11:17:07 +0000
Message-ID: <373322.rc1914649945@nixpkgs.nixlore.dev>
In-Reply-To: <373322.patch.6afc234ca972@nixpkgs.nixlore.dev>
References: <373322@nixpkgs.nixlore.dev> <373322.patch.6afc234ca972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373322#discussion_r1914649945
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1479,10 +1479,13 @@ self: super: builtins.intersectAttrs super {
> [...]
> -    configureFlags = drv.configureFlags or [] ++ [ "-fuse-pkg-config" ];
> -  }) super.postgresql-libpq;
> +  postgresql-libpq = lib.pipe super.postgresql-libpq [
> +    (appendConfigureFlag "-fuse-pkg-config")
> +    (addBuildDepend self.postgresql-libpq-pkgconfig)
> +  ];
> +
> +  postgresql-libpq-configure = addPkgconfigDepend pkgs.postgresql super.postgresql-libpq-configure;

```suggestion
  postgresql-libpq-configure = addLibrarySystemDepend pkgs.postgresql super.postgresql-libpq-configure;
```
