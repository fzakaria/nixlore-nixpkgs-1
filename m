From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Wed, 14 May 2025 00:05:34 +0000
Message-ID: <406685.rc2087790616@nixpkgs.nixlore.dev>
In-Reply-To: <406685.rc2087772113@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev> <406685.rc2087772113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685#discussion_r2087790616
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/build-config.nix b/pkgs/by-name/tr/treefmt/build-config.nix
> @@ -1,30 +1,32 @@
> [...]
> +
> +/**
> +  Build a treefmt config file from structured settings.
> +
> +  # Type
> +
> +  ```
> +  Module -> Derivation

It can take either a single module or a list of modules.

However I'm currently leaning towards list-of-modules being an undocumented/internal behaviour, in case we decide to make breaking changes in the future.
