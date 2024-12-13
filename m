From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpack: 0.36.1 -> 0.37.0
Date: Fri, 13 Dec 2024 17:55:49 +0000
Message-ID: <364979.rc1884294123@nixpkgs.nixlore.dev>
In-Reply-To: <364979.patch.55bd27ddf15b@nixpkgs.nixlore.dev>
References: <364979@nixpkgs.nixlore.dev> <364979.patch.55bd27ddf15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364979#discussion_r1884294123
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hpack/package.nix b/pkgs/by-name/hp/hpack/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +let
> +  hpack =
> +    if
> +      builtins.compareVersions haskellPackages.hpack.version haskellPackages.hpack_0_37_0.version < 0
> +    then
> +      haskellPackages.hpack_0_37_0
> +    else
> +      lib.warn "`hpack` is newer than `hpack_0_37_0`. Please remove the override in Nixpkgs: ${builtins.toPath ./package.nix}" haskellPackages.hpack;

I've added a warning here in case `hpack` gets updated past `0.37.0` without us noticing.
