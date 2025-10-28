From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 28 Oct 2025 21:01:00 +0000
Message-ID: <420575.rc2471025434@nixpkgs.nixlore.dev>
In-Reply-To: <420575.rc2205823493@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.rc2205823493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2471025434
X-GitHub-Login: hacker1024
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

Another use case for this output metadata is license checking. This system, for example, would allow one to much more easily check if their deployed system has any GPL components.

Of course, static linking/header only libraries are still an issue, but it's much easier to start from here and add a few items manually than starting from the entire derivation closure and removing all transitive build-time dependencies.
