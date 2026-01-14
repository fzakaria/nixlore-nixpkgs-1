From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.rocks-nvim: enable test
Date: Wed, 14 Jan 2026 00:33:21 +0000
Message-ID: <381036.rc2688546065@nixpkgs.nixlore.dev>
In-Reply-To: <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
References: <381036@nixpkgs.nixlore.dev> <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381036#discussion_r2688546065
X-GitHub-Login: teto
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

hum when I marked the PR ready I thought I was running the full offline testsuite but I was just running spec/plugin_spec.lua :s I am tempted to merge as is though as finding the correct set of tests to run is less trivial than I thought.   rocks.nvim has a `make test-offline` target but it's not accurate and the PLENARY_TEST_TIMEOUT are big in rocks.nvim so the timeouts are in minutes in the sandbox. I hope 1/ we can merge this PR as is 2/ updates the rocks.nvim testsuite 3/ run more tests then
