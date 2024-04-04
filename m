From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 04 Apr 2024 13:48:07 +0000
Message-ID: <294988.rc1551729228@nixpkgs.nixlore.dev>
In-Reply-To: <294988.rc1550780654@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.rc1550780654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1551729228
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,55 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
> +`pkgs/by-name/yo/youtube-dl/package.nix`:
> +
> +```nix
> +{ python3Packages }:
> +
> +with python3Packages; toPythonApplication youtube-dl
> +```
> +

How about
```suggestion

In case the top-level Python application requires a specific interpreter version, [change the implicit default value](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults) of argument `python3Packages` to the desired package set, instead of hard-coding `python3*Packages` as an argument. This ensures consistent interpreter version overriding via [`<pkg>.override](#sec-pkg-override) and argument `python3Package`.
```
