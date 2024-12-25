From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 03:02:07 +0000
Message-ID: <368048.rc1897064671@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2522289846@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2522289846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897064671
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +    buildPhase =
> +      # Start a fake (and completely unnecessary) http-server to let electron-rebuild "download" the headers and hashes
> +      ''
> +        mkdir -p http-cache/v${electronVersion}
> +        cp $electronHeaders http-cache/v${electronVersion}/node-v${electronVersion}-headers.tar.gz
> +        cp $electronHeadersSHA http-cache/v${electronVersion}/SHASUMS256.txt
> +        http-server http-cache &

I don't think this is necessary. From a glance, `electron-rebuild` supports the `--dist-url` option which should make it avoid downloading Electron headers all the same.
