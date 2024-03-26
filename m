From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Tue, 26 Mar 2024 00:44:31 +0000
Message-ID: <287609.rc1538447290@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538031441@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538031441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538447290
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +        dependencies = lib.pipe propagatedInputs [
> +          lib.flatten
> +          (lib.concatMapStrings (
> +            dep:
> +            let
> +              replacement = getReplacement newPackages dep;
> +            in
> +            lib.optionalString (dep != replacement) "s|${dep}|${replacement}|g;"

Would `lib.escapeRegex` be sufficient to avoid that problem?
