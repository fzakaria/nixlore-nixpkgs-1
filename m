From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Tue, 30 Jul 2024 21:15:07 +0000
Message-ID: <331157.rc1697604594@nixpkgs.nixlore.dev>
In-Reply-To: <331157@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1697604594
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywebcopy/package.nix b/pkgs/by-name/py/pywebcopy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-H10GiPyAvX6UVM5by4TqW+z6tcwPqskMnTML3BWJdVU=";
> +  };
> +
> +  postPatch = ''
> +    touch requirements.txt
> +  '';
> +
> +  nativeBuildInputs = with python3Packages; [ setuptools ];

```suggestion
  build-system = with python3Packages; [ setuptools ];
```

this is a new preferred way for python packages
https://nixos.org/manual/nixpkgs/unstable/#python
