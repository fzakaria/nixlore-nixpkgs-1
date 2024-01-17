From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altdns: init at unstable-2021-09-09
Date: Wed, 17 Jan 2024 06:14:57 +0000
Message-ID: <280967.rc1454679198@nixpkgs.nixlore.dev>
In-Reply-To: <280967.rc1453900115@nixpkgs.nixlore.dev>
References: <280967@nixpkgs.nixlore.dev> <280967.rc1453900115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280967#discussion_r1454679198
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altdns/package.nix b/pkgs/by-name/al/altdns/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  substituteInPlace requirements.txt \
> +    --replace "argparse" "configargparse"
> +  substituteInPlace setup.py \
> +    --replace "argparse" "configargparse"
> +  '';
> +
> +  postInstall = ''
> +    cp $src/words.txt $out/

Nope, it is not available in [wordlists](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/by-name/wo/wordlists/package.nix#L48) package. The tool just uses that list to generate permutations of probable subdomains, though we could provide a custom list I just attached to so users could try the default. It's just a 1.32KB file
