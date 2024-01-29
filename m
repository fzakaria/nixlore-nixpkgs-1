From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cook-cli: init at 0.7.1
Date: Mon, 29 Jan 2024 07:27:03 +0000
Message-ID: <280610.rc1469169477@nixpkgs.nixlore.dev>
In-Reply-To: <280610.patch.c4ff7f4c1690@nixpkgs.nixlore.dev>
References: <280610@nixpkgs.nixlore.dev> <280610.patch.c4ff7f4c1690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280610#discussion_r1469169477
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  postPatch = ''
> +    cp -r ${ui}/* "ui/public"
> +  '';
> +
> +  OPENSSL_NO_VENDOR = 1;
> +
> +  ui = buildNpmPackage {

instead of doing ui like this it would be cool if you could take a look at how we do it in [alice-lg](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/alice-lg/default.nix#L26) using `passthru` because that later allow the user to overwrite the frontend separately
