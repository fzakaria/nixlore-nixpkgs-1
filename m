From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ice: init at 2025.04.06
Date: Thu, 12 Jun 2025 12:01:59 +0000
Message-ID: <415799.rc2142556981@nixpkgs.nixlore.dev>
In-Reply-To: <415799.rc2140508172@nixpkgs.nixlore.dev>
References: <415799@nixpkgs.nixlore.dev> <415799.rc2140508172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415799#discussion_r2142556981
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    rm -rf others README.md .git*
> +
> +    mv default.yaml rime_ice_suggestion.yaml

> Does this work well in Nixpkgs since we package rime pkgs differently than arch?

Yes, it works well in Nixpkgs as long as `rime-data` and `rime-ice` are not used together.

> According to iDvel/rime-ice#1064, it seems using rime-ice together with other schemas is not supported by upstream, right?

Regarding iDvel/rime-ice#1064, it’s true that using rime-ice with other schemas is not officially supported upstream.
However, similar approaches already exist in Nixpkgs — for example, `rime-wanxiang`. Given that there’s precedent and the `longDescription` clearly documents the intended usage, I believe this implementation is reasonable.
