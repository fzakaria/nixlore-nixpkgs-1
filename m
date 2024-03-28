From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 15:04:30 +0000
Message-ID: <287609.rc1543136797@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543136797
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +        dependencies = lib.concatMapStrings (
> +          dep:
> +          let
> +            replacement = getReplacement newPackages dep;
> +          in
> +          lib.optionalString (
> +            dep != replacement
> +          ) "s|${lib.escapeRegex dep.outPath}|${lib.escapeRegex replacement.outPath}|g;"

I suspect escapeRegex won't quite do the correct thing. (Talking pretty obscure edge-cases here but I think we'd be better off doing our own escaping.)
I believe sed expects a Posix BRE for the pattern, so `|` is not interpreted as a special character but it works out because we have to escape it when not a delimiter (if it was an ERE I think we might need double escaping?).
However, in the case of `{` this works against us, escapeRegex backslash-escapes it but that in fact turns it *into* a special character for BREs.

And then there's the matter of the replacement not being an RE at all. It's a simple string except for backreferences `\0 ... \9` and `&`, which refers to the entire match. I *think* it's OK to backslash-escape all backslashes in the replacement so the former's not an issue but the latter is, escapeRegex doesn't escape ampersand.
