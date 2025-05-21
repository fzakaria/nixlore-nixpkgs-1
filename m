From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Wed, 21 May 2025 02:16:46 +0000
Message-ID: <408590.rc2099167507@nixpkgs.nixlore.dev>
In-Reply-To: <408590.rc2097642351@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev> <408590.rc2097642351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#discussion_r2099167507
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    hash =
> +      if stdenv.isDarwin then
> +        "sha256-mPvggPi8KbOCuLqHxxHPcvqSt3BGWVgsLlTIFU8mlsU="
> +      else
> +        "sha256-+6aibWImMvNe6GNP/JSos0QQJq8NZ7X4v+MwpC4BPFw=";
> +  };
> +

unfortunately the project doesn't offer linux arm64 wheels, and they have a [custom](https://github.com/matham/ffpyplayer/tree/95562a514e63287b3eef3258a88ccf3134f1d369/.ci) CI setup to build deps that I haven't had luck replicating in nix and would rather not chase. I could open an issue over there to start supporting arm64 wheels and circle back to nixpkgs when that's complete, if that's an acceptable workaround?
