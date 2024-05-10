From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.duckduckgo-search: fix build failure
Date: Fri, 10 May 2024 13:50:26 +0000
Message-ID: <310576.rc1596780216@nixpkgs.nixlore.dev>
In-Reply-To: <310576.patch.28440a293f47@nixpkgs.nixlore.dev>
References: <310576@nixpkgs.nixlore.dev> <310576.patch.28440a293f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310576#discussion_r1596780216
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -1,57 +1,72 @@
> [...]
> +  orjson_3_10_3 = orjson.overrideAttrs (oldAttrs: rec {
> +    version = "3.10.3";
> +    src = fetchFromGitHub {
> +      owner = "ijl";
> +      repo = "orjson";
> +      rev = "refs/tags/${version}";
> +      hash = "sha256-bK6wA8P/IXEbiuJAx7psd0nUUKjR1jX4scFfJr1MBAk=";
> +    };

maybe consider using `finalAttrs` in `overrideAttrs`
https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideAttrs

```suggestion
  orjson_3_10_3 = orjson.overrideAttrs (finalAttrs: oldAttrs: {
    version = "3.10.3";
    src = fetchFromGitHub {
      owner = "ijl";
      repo = "orjson";
      rev = "refs/tags/${finalAttrs.version}";
      hash = "sha256-bK6wA8P/IXEbiuJAx7psd0nUUKjR1jX4scFfJr1MBAk=";
    };
```
