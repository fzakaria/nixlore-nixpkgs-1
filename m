From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Wed, 14 Aug 2024 03:59:41 +0000
Message-ID: <333137.rc1716278359@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716278359
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -133,8 +137,52 @@ in
> [...]
>  
> +  # Build node modules from package.json & package-lock.json
> +  buildNodeModules =
> +    { npmRoot ? null
> +    , package ? importJSON (npmRoot + "/package.json")
> +    , packageLock ? importJSON (npmRoot + "/package-lock.json")
> +    , nodejs
> +    , derivationArgs ? { }

This is much better. Thank you.
