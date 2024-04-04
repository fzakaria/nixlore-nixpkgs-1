From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: document fetchurl more completely, follow doc conventions
Date: Thu, 04 Apr 2024 04:48:56 +0000
Message-ID: <300429.rc1550917543@nixpkgs.nixlore.dev>
In-Reply-To: <300429.rc1549272848@nixpkgs.nixlore.dev>
References: <300429@nixpkgs.nixlore.dev> <300429.rc1549272848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300429#discussion_r1550917543
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -157,27 +157,383 @@ Here are security considerations for this scenario:
> [...]
> +The resulting [store path](https://nixos.org/manual/nix/stable/store/store-path) is determined by the hash given to `fetchurl`, and also the `name` (or `pname` and `version`) values.
> +
> +If neither `name` nor `pname` and `version` are specified when calling `fetchurl`, it will default to using the [basename](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-baseNameOf) of `url` or the first element of `urls`.
> +If `pname` and `version` are specified, `fetchurl` will use those values and will ignore `name`, even if it is also specified.
> +
> +### Inputs {#sec-pkgs-fetchers-fetchurl-inputs}
> +
> +`fetchurl` expects a single argument with the following attributes:

I'm keeping the "attributes" bit to avoid confusion (e.g. someone thinking 'are attribute set "entries" different from their attributes?').

```suggestion
`fetchurl` requires an attribute set with the following attributes:
```
