From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: fix cross
Date: Sun, 04 Aug 2024 12:59:24 +0000
Message-ID: <330613.rc1703186863@nixpkgs.nixlore.dev>
In-Reply-To: <330613.rc1702762181@nixpkgs.nixlore.dev>
References: <330613@nixpkgs.nixlore.dev> <330613.rc1702762181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330613#discussion_r1703186863
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/babl/default.nix b/pkgs/development/libraries/babl/default.nix
> @@ -41,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    mesonFlags = [
>      "-Dprefix-dev=${placeholder "dev"}"
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    # Docs are opt-out in native but opt-in in cross builds.

That sentence is meant to describe the upstream defaults. I guess I should clarify that.
