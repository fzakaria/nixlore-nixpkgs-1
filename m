From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.15 -> 0.1.17
Date: Sun, 01 Dec 2024 03:28:26 +0000
Message-ID: <360344.rc1864719115@nixpkgs.nixlore.dev>
In-Reply-To: <360344.rc1864714679@nixpkgs.nixlore.dev>
References: <360344@nixpkgs.nixlore.dev> <360344.rc1864714679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360344#discussion_r1864719115
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -14,11 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    version = manifest.version;
>  
> -  src =
> -    let
> -      system = stdenv.hostPlatform.system;
> -    in
> -    fetchurl (manifest.assets.${system} or (throw "Unsupported system: ${system}"));
> +  src = fetchurl (manifest.assets.${stdenv.hostPlatform.system});

`meta.platforms` is moreso a suggestion that can be easily overridden (and often is) by `$NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM` or the `allowUnsupportedSystem` config option. Having fallbacks like these when accessing attrsets in easily fallible ways helps avoid extremely vague error messages that can result from that, and should definitely be kept
