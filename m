From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 11:49:14 +0000
Message-ID: <394552.rc2020135927@nixpkgs.nixlore.dev>
In-Reply-To: <394552.rc2020112721@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.rc2020112721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020135927
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    setuptools
> +  ];
> +
> +  postPatch = ''
> +    # Replace OTB_ROOT with the actual path from nix build (so one doesn't have to set it during runtime)
> +    substituteInPlace pyotb/helpers.py --replace-fail 'OTB_ROOT = os.environ.get("OTB_ROOT")' 'OTB_ROOT = "${otb}"'
> +
> +    # Remove setting these path as we have build OTB from source and these are statically linked, no need to set these environment

Thanks @GaetanLepage !

I have updated it.
