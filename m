From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 09:38:11 +0000
Message-ID: <355053.rc1837776955@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837776955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5942,7 +5944,17 @@ with pkgs;
> [...]
> +    ({
> +      yarn-berry3 = callPackage ../development/tools/yarn-berry { berryVersion = 3; };
> +
> +      yarn-berry4 = callPackage ../development/tools/yarn-berry { };
> +    })
> +    yarn-berry3
> +    yarn-berry4
> +    ;

So this is the hack that makes nixpkgs-vet happy? It shouldn't be a blocker, but it'd be interesting to try to put `yarn-berry` in `pkgs/by-name/ya/yarn-berry/package.nix`, and in `ya/yarn-berry3/package.nix` put something like:

```nix
{
  yarn-berry,
}:

yarn-berry.override {
  berryVersion = 3;
}
```

Along with `pkgs/by-name/ya/yarn-berry4/package.nix`:

```nix
{
  yarn-berry,
}:

yarn-berry.override {
  berryVersion = 4;
}
```
