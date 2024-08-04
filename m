From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fontmake: modernize and add optional dependencies
Date: Sun, 04 Aug 2024 19:51:55 +0000
Message-ID: <332298.rc1703371759@nixpkgs.nixlore.dev>
In-Reply-To: <332298.patch.16b81d14daf1@nixpkgs.nixlore.dev>
References: <332298@nixpkgs.nixlore.dev> <332298.patch.16b81d14daf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332298#discussion_r1703371759
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttfautohint-py/default.nix b/pkgs/development/python-modules/ttfautohint-py/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "ttfautohint-py";
> +  version = "0.5.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "fonttools";
> +    repo = "ttfautohint-py";
> +    rev = "v${version}";

Helps to avoid branch/tag confusion.

```suggestion
    rev = "refs/tags/v${version}";
```
