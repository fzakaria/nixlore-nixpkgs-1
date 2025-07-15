From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 15 Jul 2025 21:41:34 +0000
Message-ID: <420575.rc2208763622@nixpkgs.nixlore.dev>
In-Reply-To: <420575.rc2205823493@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.rc2205823493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2208763622
X-GitHub-Login: Princemachiavelli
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

@roberth There's certainly a lot of truth to your analysis. I still think there may be additional value in keeping the meta in the outputs as well - even if it's only ~95% accurate. Even using derivations, do all language ecosystems (rust, go, npm, etc.) have a single derivation per-dependency? If not, we would encounter the same issue.

In any case, updating bonbom/sbomnix to take advantage of the derivation directly will take some time anyway and is probably sufficient for my uses. I'll move the `nix-support/meta.json` stdenv hook into it separate PR.
