From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ice: init at 2025.04.06
Date: Thu, 12 Jun 2025 11:37:38 +0000
Message-ID: <415799.rc2142480807@nixpkgs.nixlore.dev>
In-Reply-To: <415799.rc2140508172@nixpkgs.nixlore.dev>
References: <415799@nixpkgs.nixlore.dev> <415799.rc2140508172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415799#discussion_r2142480807
X-GitHub-Login: jian-lin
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

> This is the packaging approach used in the AUR.

Does this work well in Nixpkgs since we package rime pkgs differently than arch?  For example, there are more naminh collisions in Nixpkgs since we do not split rime-data.

> The advantage is that users can still use the default.yaml provided by rime-data to configure Rime, allowing rime-ice to be used modularly as an input schema.

According to https://github.com/iDvel/rime-ice/issues/1064, it seems using rime-ice together with other schemas is not supported by upstream, right?
