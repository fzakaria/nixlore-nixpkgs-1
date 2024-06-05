From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi4wofi: Init at unstable-2023-08-24
Date: Wed, 05 Jun 2024 23:19:47 +0000
Message-ID: <264511.rc1628553224@nixpkgs.nixlore.dev>
In-Reply-To: <264511.rc1628552970@nixpkgs.nixlore.dev>
References: <264511@nixpkgs.nixlore.dev> <264511.rc1628552970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264511#discussion_r1628553224
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wifi4wofi/default.nix b/pkgs/applications/misc/wifi4wofi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-a3nLCYZhXcW9dKdPUBp7z98tM7jaCSk1AaebfIde2tg=";
> +  };
> +
> +  buildInputs = [ iw networkmanager wofi yad ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src/${pname} $out/bin/${pname}

Please also wrap it to ensure the [dependencies](https://github.com/fearlessgeekmedia/wifi4wofi?tab=readme-ov-file#dependencies) are in PATH
