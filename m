From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwalarmctl: init at 0.1.0
Date: Wed, 05 Jun 2024 12:35:58 +0000
Message-ID: <316279.rc1627678911@nixpkgs.nixlore.dev>
In-Reply-To: <316279.rc1623947848@nixpkgs.nixlore.dev>
References: <316279@nixpkgs.nixlore.dev> <316279.rc1623947848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316279#discussion_r1627678911
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwalarmctl/package.nix b/pkgs/by-name/pw/pwalarmctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "pwalarmd";
> +    rev = "v${version}";
> +    hash = "sha256-xoC1PtDQjkvoWb9x8A43ITo6xyYOv9hxH2pxiZBBvKI=";
> +  };
> +
> +  configurePhase = ''
> +    cargo check
> +  '';

Oh, okay. Does `preBuild` work here instead of `configurePhase`? Otherwise, you need to add `runHook preConfigure` and `runHook postConfigure` in it.
