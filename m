From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wslink: init at 2.3.4
Date: Sun, 15 Jun 2025 02:15:17 +0000
Message-ID: <416458.rc2147402247@nixpkgs.nixlore.dev>
In-Reply-To: <416458.patch.55d86ec3e920@nixpkgs.nixlore.dev>
References: <416458@nixpkgs.nixlore.dev> <416458.patch.55d86ec3e920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416458#discussion_r2147402247
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wslink/default.nix b/pkgs/development/python-modules/wslink/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # add missing version string to dist-info
> +  postPatch = ''
> +    sed -i "/name *= */a\    version='${version}'," python/setup.py
> +  '';
> +
> +  preConfigure = ''
> +    cd python
> +  '';

How about using `sourceRoot = "${src.name}/python"` ?
