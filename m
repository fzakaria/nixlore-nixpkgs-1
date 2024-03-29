From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 00:19:13 +0000
Message-ID: <287609.rc1543881111@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543010847@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543010847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543881111
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +  # Produces a list of overrides for the given package set and SDK Version.
> +  # If you want to manually specify a mapping, this is where you should do it.
> +  mkOverrides =
> +    pkgs: sdk: version:
> +    lib.concatMap expandOutputs [
> +      # Libsystem needs to match the one used by the SDK or weird errors happen.
> +      {
> +        original = pkgs.darwin.apple_sdk.Libsystem;

Yes. I set it in 36202add013a8a81b75b61de4f53955fd91b2900.
