From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 23:13:08 +0000
Message-ID: <333137.rc1716077796@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716077796
X-GitHub-Login: philiptaron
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

If you used `derivationArgs`, that would enable flipping the order of this `//` operator, so that the user-specified args would override the defaults, rather than having (say) the `passAsFile` or `postPatch` attributes be completely ignored.

We still need a better way of customizing all this. It's possible that the better way is not do `derivationArgs` and instead ask the user to use `overrideAttrs`.

I think, after writing it up, that's what I prefer.
