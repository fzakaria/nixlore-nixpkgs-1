From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 04 Apr 2024 02:28:30 +0000
Message-ID: <294988.rc1550780654@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1550780654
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

Document the way to ping the Python version of a Python application exposed this way for override interface consistency. (Feel free to rephrase it.)

````suggestion

In case the top-level Python application requires a specific interpreter version, specify the canonical `python3Packages` to use in `all-packages.nix`, instead of hard-coding the desired `python3*Packages`, to keep the [override](#sec-pkg-override) interface consistent.

::: {.example #ex-topythonapplication-by-name-ping}
# Ping the interpreter version of a Python application exposed in `pkgs/by-name`.
```nix
{
  youtube-dl = callPackage ../by-name/yo/youtube-dl/package.nix {
    python3Packages = python312Packages;
  };
}
```
:::
````
