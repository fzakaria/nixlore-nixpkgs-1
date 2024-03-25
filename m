From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 18:06:37 +0000
Message-ID: <287609.rc1538031441@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538031441
X-GitHub-Login: toonn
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

This does also rely on the pattern not containing any of the special characters, no? The most problematic one would be `.` probably. Coming up with an actual problematic example is not straightforward, maybe `img2txt` and `img.txt`. But if we're not going to do proper escaping can we at least check for problematic characters and throw an error or warning?

Alternatively we could consider relying on one of the substitute functions or a tool that doesn't have the same limitations? Not sure whether awk or perl might fit the bill?
