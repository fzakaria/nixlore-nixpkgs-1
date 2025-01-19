From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sun, 19 Jan 2025 19:08:48 +0000
Message-ID: <374461.rc1921615114@nixpkgs.nixlore.dev>
In-Reply-To: <374461.rc1921514614@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.rc1921514614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r1921615114
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  optional-dependencies = {
> +    complete = [
> +      numpy
> +      pillow
> +    ];
> +  };
> +

I am not sure. They seem to take care of optionality for the modules, e.g. here catching ImportError: https://github.com/pypdfium2-team/pypdfium2/blob/9e55a45e1ad7874de6fb2b6273cf7d0edfcea624/src/pypdfium2/_cli/imgtopdf.py#L10

and they document these as optional in README: https://github.com/pypdfium2-team/pypdfium2/blob/9e55a45e1ad7874de6fb2b6273cf7d0edfcea624/README.md?plain=1#L181

They seem to have an opinion on extras_require: https://github.com/pypdfium2-team/pypdfium2/blob/9e55a45e1ad7874de6fb2b6273cf7d0edfcea624/setup.cfg#L6 and instead use requirements files. (The one with the dependencies is called converters.txt, so maybe we should rename the optional-dependencies attribute from complete to converters?)

In this case, should we continue using optional-dependencies, even if they are not properly listed in extras_require?
