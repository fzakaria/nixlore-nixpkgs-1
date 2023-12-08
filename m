From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.5.4 -> 4.9.1
Date: Fri, 08 Dec 2023 01:12:10 +0000
Message-ID: <272774.rc1419816864@nixpkgs.nixlore.dev>
In-Reply-To: <272774.patch.d31e17fa566a@nixpkgs.nixlore.dev>
References: <272774@nixpkgs.nixlore.dev> <272774.patch.d31e17fa566a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272774#discussion_r1419816864
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
> @@ -2,20 +2,25 @@
> [...]
> +        url = "https://saucelabs.com/downloads/sc-${version}-linux.tar.gz";
> +        hash = "sha256-S3vzng6b0giB6Zceaxi62pQOEHysIR/vVQmswkEZ0/M=";
> +      };
> +      darwin = fetchurl {
> +        url = "https://saucelabs.com/downloads/sc-${version}-osx.zip";
> +        hash = "sha256-6tJayqo+p7PMz8M651ikHz6tEjGjRIffOqQBchkpW5Q=";
> +      };
> +    };

```suggestion
    sources = rec {
      x86_64-linux = fetchurl {
        url = "https://saucelabs.com/downloads/sc-${version}-linux.tar.gz";
        hash = "sha256-S3vzng6b0giB6Zceaxi62pQOEHysIR/vVQmswkEZ0/M=";
      };
      x86_64-darwin = fetchurl {
        url = "https://saucelabs.com/downloads/sc-${version}-osx.zip";
        hash = "sha256-6tJayqo+p7PMz8M651ikHz6tEjGjRIffOqQBchkpW5Q=";
      };
      aarch64-darwin = x86_64-darwin;
    };
```
