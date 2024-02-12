From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localai: init at 2.8.0
Date: Mon, 12 Feb 2024 11:57:19 +0000
Message-ID: <288269.rc1486083445@nixpkgs.nixlore.dev>
In-Reply-To: <288269.rc1486082127@nixpkgs.nixlore.dev>
References: <288269@nixpkgs.nixlore.dev> <288269.rc1486082127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288269#discussion_r1486083445
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localai/package.nix b/pkgs/by-name/lo/localai/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +    make prepare-sources
> +    go mod tidy -v
> +  '';
> +
> +  proxyVendor = true;
> +
> +  buildPhase = ''
> +    mkdir sources

can this be done via `makeFlags` and the inherited buildPhase ? doesn't upstream run `mkdir sources` ?
