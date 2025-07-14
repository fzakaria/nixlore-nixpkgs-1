From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Mon, 14 Jul 2025 21:23:34 +0000
Message-ID: <420575.rc2205854629@nixpkgs.nixlore.dev>
In-Reply-To: <420575.rc2205823493@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.rc2205823493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2205854629
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -714,6 +716,15 @@ let
> [...]
> +      preserveMetaFields ? [
> +        "name"
> +        "pname"
> +        "version"
> +        "license"
> +        "vendor"
> +        "cpe"
> +        "mainProgram"

It might be wrong to write this to any outputs at all.
These things are quite subtle and by doing this we're not just creating worse data quality, but setting our users up for failure, because outputs by their very nature do not take into account all the build inputs, whose licenses and vulnerabilities will affect the output anyway. The closure of outputs is incomplete, so any analysis done using it will also be incomplete.

To illustrate, a static library dependency becomes part of the output (bytes, vulns, licenses), but it does not leave behind a reference to the original library and its `meta.json`.

In other words, tools should take into account the *derivation* closure, not just the *output's* closure. By storing the `meta` info in the *derivation* closure, we provide it faithfully in its original shape, and we set up our users to consider how to deal with these characteristics, instead of nudging them down the wrong path.
