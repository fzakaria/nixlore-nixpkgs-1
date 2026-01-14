From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.rocks-nvim: enable test
Date: Wed, 14 Jan 2026 11:40:31 +0000
Message-ID: <381036.rc2690098397@nixpkgs.nixlore.dev>
In-Reply-To: <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
References: <381036@nixpkgs.nixlore.dev> <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381036#discussion_r2690098397
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -997,6 +997,29 @@ in
> [...]
> +    ];
> +
> +    checkPhase = ''
> +      runHook preCheck
> +      export HOME=$(mktemp -d)
> +      # helpers_spec tries to access network. Remove when 'offline' testsuite gets fixed
> +      rm spec/operations/helpers_spec.lua
> +      busted --lua=nlua -v --run=offline spec/plugin_spec.lua

todo: After the rocks.nvim 2.47.1 release, this can be reduced to:

```sh
busted -v --run=offline
```

No need to specify `--lua`, as it's specified in the `.busted` file for all profiles.
