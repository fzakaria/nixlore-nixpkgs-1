From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Mon, 23 Jun 2025 12:16:47 +0000
Message-ID: <417857.rc2161483151@nixpkgs.nixlore.dev>
In-Reply-To: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2161483151
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "xtensor-blas";
> +    tag = finalAttrs.version;
> +    hash = "sha256-1ZBM1pMXsZNLf1ywUjXrGArnpoeoL5XsnD1IN528U7M=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    gtest

Shouldn't this go into `checkInputs` instead? GTest should be necessary only when building tests.
