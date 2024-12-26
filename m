From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Thu, 26 Dec 2024 17:34:24 +0000
Message-ID: <368048.rc1898034715@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2523369274@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2523369274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1898034715
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +      # Start a fake (and completely unnecessary) http-server to let electron-rebuild "download" the headers and hashes
> +      ''
> +        runHook preBuild
> +
> +        mkdir -p http-cache/v${electronPackage.version}
> +        cp $electronHeaders http-cache/v${electronPackage.version}/node-v${electronPackage.version}-headers.tar.gz
> +        cp $electronHeadersSHA http-cache/v${electronPackage.version}/SHASUMS256.txt
> +        http-server http-cache &

I think `__darwinAllowLocalNetworking = true;` needs to be set for it to compile on Darwin (I know you're not adding Darwin support yet but it's still good to set this IMO as a reminder)
