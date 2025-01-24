From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at 0-unstable-2025-01-06
Date: Fri, 24 Jan 2025 14:19:29 +0000
Message-ID: <371817.rc1928753832@nixpkgs.nixlore.dev>
In-Reply-To: <371817.rc1928688134@nixpkgs.nixlore.dev>
References: <371817@nixpkgs.nixlore.dev> <371817.rc1928688134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371817#discussion_r1928753832
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    src = fetchzip {
> +      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip";
> +      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
> +    };
> +
> +    installPhase = ''
> +      cp -r VST2_SDK $out
> +    '';

I'm not a lawyer, but I don't see how exposing the derivation makes it more of an issue than it already is:
that derivation is built (as a dependency of other drvs) so that zip archive can be downloaded from cache.nixos.org.

In any case, feel free to go-ahead with the inline definition, and open an issue about the duplication and possible license problems.
