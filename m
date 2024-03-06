From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-backup: init at 0-unstable-2023-02-24
Date: Wed, 06 Mar 2024 20:31:15 +0000
Message-ID: <293368.rc1515119056@nixpkgs.nixlore.dev>
In-Reply-To: <293368.patch.103abe50d455@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev> <293368.patch.103abe50d455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368#discussion_r1515119056
X-GitHub-Login: lolbinarycat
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

it's unclear to me what this does, especially considering the whole derivation seems to just be copying a file to the output.

maybe add a comment for why this is needed?
