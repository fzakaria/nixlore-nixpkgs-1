From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mamba-ssm: init at 2.2.2
Date: Fri, 13 Sep 2024 14:14:16 +0000
Message-ID: <341195.rc1758952619@nixpkgs.nixlore.dev>
In-Reply-To: <341195.rc1757971907@nixpkgs.nixlore.dev>
References: <341195@nixpkgs.nixlore.dev> <341195.rc1757971907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341195#discussion_r1758952619
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-p5x5u3zEmEMN3mWd88o3jmcpKUnovTvn7I9jIOj/ie0=";
> +  };
> +
> +  build-system = [
> +    ninja
> +    which
> +  ];

that doesn't seem to be true practically at least, if I remove `which` from `build-system` it fails to build, so `build-system` is honouring non-python deps. But moving it to `nativeBuildInputs` does work.
