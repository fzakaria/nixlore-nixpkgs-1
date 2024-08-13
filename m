From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 23:54:35 +0000
Message-ID: <333137.rc1716117169@nixpkgs.nixlore.dev>
In-Reply-To: <333137.rc1716077796@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.rc1716077796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716117169
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -127,8 +127,54 @@ in
> [...]
> +    in
> +    { npmRoot ? null
> +    , package ? importJSON (npmRoot + "/package.json")
> +    , packageLock ? importJSON (npmRoot + "/package-lock.json")
> +    , nodejs
> +    , ...
> +    }@attrs:
> +    stdenv.mkDerivation (cleanAttrs attrs // {

`derivationArgs` is indeed nicer, but makes for a little bit more awkward code because of ordering.

Flipping the merge order from: `passed // computed` to `computed // passed` means we have to add a third attrset merge: `computed // passed // computed+passed`.
Otherwise a user passing `nativeBuildInputs` or `passAsFile` would erase the computed ones.

I'm not to keen on telling users to use `overrideAttrs` instead of passing things up-front.
With `derivationArgs` you could easily pass options up-front or use `overrideAttrs`, whatever is easier.
