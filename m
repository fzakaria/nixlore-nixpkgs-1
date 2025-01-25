From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 25 Jan 2025 06:43:31 +0000
Message-ID: <376299.rc1929488293@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc1929315960@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc1929315960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929488293
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/fetch-deps/default.nix b/pkgs/by-name/bu/bun/fetch-deps/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +            moreutils
> +            bun
> +          ];
> +
> +          installPhase = ''
> +            runHook preInstall
> +
> +            lockfileVersion="$(jq -r .lockfileVersion bun.lock)"

I am having a problem at the test app `nativeBuildInputs = [ unzip ];` not running the setup hook I have asked in nixos discord and matrix nothing.... I might make an issue idk if this is my fault at all.
