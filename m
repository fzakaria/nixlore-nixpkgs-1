From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Sun, 15 Dec 2024 19:59:58 +0000
Message-ID: <355232.rc1885834008@nixpkgs.nixlore.dev>
In-Reply-To: <355232.patch.4e485924299f@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.patch.4e485924299f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1885834008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  postInstall =
> +    ''
> +      mkdir -p $out/bin
> +      mv $out/bindiff-prefix/bindiff{,_config_setup} $out/bin
> +    ''
> +    + lib.optionalString enableIDA ''
> +      mkdir -p $out/lib
> +      mv $out/bindiff-prefix/bindiff*_ida*.so $out/lib

(same as the other comment)
