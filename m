From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.rocks-nvim: enable test
Date: Sat, 17 Jan 2026 22:46:05 +0000
Message-ID: <381036.rc2701762724@nixpkgs.nixlore.dev>
In-Reply-To: <381036.rc2690091468@nixpkgs.nixlore.dev>
References: <381036@nixpkgs.nixlore.dev> <381036.rc2690091468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381036#discussion_r2701762724
X-GitHub-Login: teto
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

I've added `writableTmpDirAsHomeHook` instead
