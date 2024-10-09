From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Wed, 09 Oct 2024 13:21:27 +0000
Message-ID: <347450.rc1793518912@nixpkgs.nixlore.dev>
In-Reply-To: <347450.patch.fd53ec0b2a47@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev> <347450.patch.fd53ec0b2a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#discussion_r1793518912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
> @@ -1,31 +1,34 @@
> [...]
> +        stripRoot = false;
> +      };
> +      x86_64-linux = fetchurl {
> +        url = "https://github.com/ppy/osu/releases/download/${version}/osu.AppImage";
> +        hash = "sha256-zQnR3KwlE1gTWH8f+GDRBsc7Whfn9XpT1D/NLg5TtrU=";
> +      };
> +    }
> +    .${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");

```suggestion
    .${stdenv.system} or (throw "osu-lazer-bin: ${stdenv.system} is unsupported.");
```
pname is not necessarily the attr which is important here.
