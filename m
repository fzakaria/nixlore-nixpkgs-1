From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzportable: init at 2.0.0-indev+20241012190425
Date: Thu, 07 Nov 2024 13:51:14 +0000
Message-ID: <312424.rc1832716909@nixpkgs.nixlore.dev>
In-Reply-To: <312424.rc1829020029@nixpkgs.nixlore.dev>
References: <312424@nixpkgs.nixlore.dev> <312424.rc1829020029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312424#discussion_r1832716909
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcrc/default.nix b/pkgs/development/python-modules/fastcrc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-HSYntwCIHtfAaIdEqw7kofO3lpeYcCiGlafOgI5K7mk=";
> +  };
> +

Yes, an uncompiled Python file may block the import.
We usually remove the python files from the source (rm -r fastcrc) or run `cd $out` in preCheck phase.
