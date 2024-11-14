From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 08:50:52 +0000
Message-ID: <354119.rc1841799046@nixpkgs.nixlore.dev>
In-Reply-To: <354119.patch.1b169c7edf40@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.patch.1b169c7edf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1841799046
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      hash = selectSystem {
> +        x86_64-linux = "sha256-h4Pg5G2EYSUie3c11WJcKESiX/MVwL9gooNNRXYiuSE=";
> +        aarch64-linux = "sha256-oAmM+alF7047HqfHd3B+nFPYw8GRiJOnLPH8bD6RnBQ=";
> +        x86_64-darwin = "sha256-SC+sG54j3qb5ON4bBS1IWB0hLFXUihA2k6SZsZjO+Dc=";
> +        aarch64-darwin = "sha256-uiEMupBSl6QPWHbzs8vyC/JHl5cvHuwoGtC+2cGqR64=";
> +      };
> +    in
> +    fetchurl {

Why not use `fetchzip` if you have to unpack it anyway? (Contrary to its name, `fetchzip` supports many more formats than just zip)
