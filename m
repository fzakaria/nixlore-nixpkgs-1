From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.rocks-nvim: enable test
Date: Tue, 13 Jan 2026 21:34:03 +0000
Message-ID: <381036.rc2688195643@nixpkgs.nixlore.dev>
In-Reply-To: <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
References: <381036@nixpkgs.nixlore.dev> <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381036#discussion_r2688195643
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -997,6 +997,29 @@ in
> [...]
> +      "bootstrap" # tries to install luarocks from network
> +    ];
> +
> +    checkPhase = ''
> +      runHook preCheck
> +      export HOME=$(mktemp -d)
> +      # helpers_spec tries to access network. Remove when 'offline' testsuite gets fixed
> +      rm spec/operations/helpers_spec.lua

helpers_spec.lua needs to be tagged as #online .
