From: "xaverhimmelsbach" <xaverhimmelsbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-backup: init at 0-unstable-2023-02-24
Date: Wed, 06 Mar 2024 21:54:43 +0000
Message-ID: <293368.rc1515205254@nixpkgs.nixlore.dev>
In-Reply-To: <293368.rc1515119056@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev> <293368.rc1515119056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368#discussion_r1515205254
X-GitHub-Login: xaverhimmelsbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-backup/package.nix b/pkgs/by-name/sp/spotify-backup/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-+z9IWgtc71GPPLDqNU4PXFDyD5Dczp3Bbrwzy/DaIts=";
> +  };
> +
> +  preBuild = ''
> +    cat > setup.py << EOF
> +from setuptools import setup
> +setup(scripts=['spotify-backup.py'])
> +EOF'';

You're right, I did it that way because I started with the general python packaging template which assumes a setup.py existing.
I've switched to a simpler derivation after finding this approach: [https://stackoverflow.com/a/43837692](https://stackoverflow.com/a/43837692). I hope it's clearer this way.
