From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Tue, 12 Mar 2024 13:18:31 +0000
Message-ID: <272895.rc1521451469@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1521451469
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  preBuild = ''
> +    VERSION=v${version} go generate buildinfo/buildinfo.go
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/
> +    # include frontend so that the nixos module can use it.

If we're going to handle the UI linking in the NixOS module, we should omit it from the package, otherwise we'll end up with an extra copy of the UI in the nix store that we don't need.

Or, at least replace it with a link instead of a copy.
