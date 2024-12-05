From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 9.6 -> 10.3
Date: Thu, 05 Dec 2024 23:20:04 +0000
Message-ID: <356025.rc1872298547@nixpkgs.nixlore.dev>
In-Reply-To: <356025.r2483211729@nixpkgs.nixlore.dev>
References: <356025@nixpkgs.nixlore.dev> <356025.r2483211729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356025#discussion_r1872298547
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zxcvbn-rs-py/default.nix b/pkgs/development/python-modules/zxcvbn-rs-py/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-hy23vyS78B78B5NHk0CU11awfpJD2aeD9dEWbCR9q6c=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
> +
> +  build-system = [ rustPlatform.maturinBuildHook ];

Nit: I think this should go into nativeBuildInputs, as you're placing the hook here rather than the package...but Maturin still is the build system so 🤷
