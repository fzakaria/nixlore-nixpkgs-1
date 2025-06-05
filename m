From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cypari: init at 2.5.5
Date: Thu, 05 Jun 2025 17:34:03 +0000
Message-ID: <411812.rc2129506216@nixpkgs.nixlore.dev>
In-Reply-To: <411812.patch.f92ec9fd150f@nixpkgs.nixlore.dev>
References: <411812@nixpkgs.nixlore.dev> <411812.patch.f92ec9fd150f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411812#discussion_r2129506216
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +let
> +  pariVersion = "2.15.4";
> +  gmpVersion = "6.3.0";
> +
> +  pariSrc = fetchurl {
> +    url = "https://pari.math.u-bordeaux.fr/pub/pari/OLD/2.15/pari-${pariVersion}.tar.gz";

```suggestion
    url = "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.major minor ...}/pari-${pariVersion}.tar.gz";
```
