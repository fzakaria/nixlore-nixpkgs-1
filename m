From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.2.8 -> 0.3.1
Date: Thu, 02 Nov 2023 12:23:49 +0000
Message-ID: <264957.rc1380021922@nixpkgs.nixlore.dev>
In-Reply-To: <264957.patch.81e926c88b0d@nixpkgs.nixlore.dev>
References: <264957@nixpkgs.nixlore.dev> <264957.patch.81e926c88b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264957#discussion_r1380021922
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -22,74 +23,41 @@
> [...]
> +      "vger-0.2.7" = "sha256-+3Z0mcR+tcQRuBGaluF6Z7goGZ6Lm7ShB8ASNnWmXNo=";
> +      "wasi-experimental-http-wasmtime-0.10.0" = "sha256-FuF3Ms1bT9bBasbLK+yQ2xggObm/lFDRyOvH21AZnQI=";
> +      "winit-0.29.2" = "sha256-XyhnALOjYEY340ZhVl39JmXZgSfYSemL1gka6wpw+DI=";
>      };
>    };
>  
> -  postPatch = ''
> -    substituteInPlace lapce-ui/Cargo.toml --replace ", \"lapce-data/updater\"" ""

The self-updater mechanism is still there, but it's in a different place now.
``substituteInPlace lapce-app/Cargo.toml --replace ", \"updater\"" ""``
