From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Mon, 02 Jun 2025 17:17:56 +0000
Message-ID: <408421.rc2121744707@nixpkgs.nixlore.dev>
In-Reply-To: <408421.rc2120940347@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.rc2120940347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2121744707
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # The other variables are set so that the output of dsnet version shows the
> +  # git ref and the release version from github.
> +  # Ref <https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432097657>
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-X github.com/naggie/dsnet.VERSION=${finalAttrs.version}"
> +    "-X github.com/naggie/dsnet.GIT_COMMIT=v${finalAttrs.src.tag}"

ah -- the problem is, in dsnet versions are prefixed with `v`. It seems that nixpkgs prefers semver, without a leading v. What's the best thing to do here? Include the `v` for the package version?

I can also drop the `v` dsnet upstream.
