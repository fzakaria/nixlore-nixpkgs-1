From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.rocks-nvim: enable test
Date: Wed, 14 Jan 2026 11:38:28 +0000
Message-ID: <381036.rc2690091468@nixpkgs.nixlore.dev>
In-Reply-To: <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
References: <381036@nixpkgs.nixlore.dev> <381036.patch.cf95e8f6dcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381036#discussion_r2690091468
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -997,6 +997,29 @@ in
> [...]
> +
> +    nvimSkipModules = [
> +      "bootstrap" # tries to install luarocks from network
> +    ];
> +
> +    checkPhase = ''
> +      runHook preCheck
> +      export HOME=$(mktemp -d)

suggestion: I believe this is what the `preCheck` hook is for, isn't it?
I would do this:

```nix
preCheck = ''
  export HOME=$NIX_BUILD_TOP/home
'';
