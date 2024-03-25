From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{jax,wandb}: exclude from bulk updates
Date: Mon, 25 Mar 2024 20:43:39 +0000
Message-ID: <298939.rc1538212101@nixpkgs.nixlore.dev>
In-Reply-To: <298939.patch.04aa995e2ad8@nixpkgs.nixlore.dev>
References: <298939@nixpkgs.nixlore.dev> <298939.patch.04aa995e2ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298939#discussion_r1538212101
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -38,7 +38,7 @@ buildPythonPackage rec {
>      owner = "google";
>      repo = "jax";
>      # google/jax contains tags for jax and jaxlib. Only use jax tags!
> -    rev = "refs/tags/jaxlib-v${version}";
> +    rev = "refs/tags/jax-v${version}";
>      hash = "sha256-poQQo2ZgEhPYzK3aCs+BjaHTNZbezJAECd+HOdY1Yok=";

Note to self: updating the hash here is not necessary since both `jax-v0.4.25` and `jaxlib-v0.4.24` tags point to https://github.com/google/jax/commit/f9e20d58754283de87b2ed35cc9df58bcdff2073 at the time of writing.
