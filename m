From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 04:45:08 +0000
Message-ID: <310617.rc1641609049@nixpkgs.nixlore.dev>
In-Reply-To: <310617.patch.e4e8867d5b57@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.patch.e4e8867d5b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1641609049
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babeltrace2/package.nix b/pkgs/by-name/ba/babeltrace2/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  configureFlags = [
> +    (lib.enableFeature enableMan "man-pages")
> +    (lib.enableFeature enablePython "python-bindings")
> +    (lib.enableFeature enablePython "python-plugins")
> +  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--disable-debug-info";
> +
> +
> +  makeFlags = [ "CFLAGS=-Wno-error=stringop-truncation -Wno-error=null-dereference" ];

Just out of curiosity, is upstream aware that they need these loosening CFLAGS to make it work? It'd be nice to put a link if they do.
