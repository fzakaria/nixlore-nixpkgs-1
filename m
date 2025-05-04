From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcov: init at 1.16
Date: Sun, 04 May 2025 10:52:33 +0000
Message-ID: <393729.rc2072584140@nixpkgs.nixlore.dev>
In-Reply-To: <393729.patch.067205043b07@nixpkgs.nixlore.dev>
References: <393729@nixpkgs.nixlore.dev> <393729.patch.067205043b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393729#discussion_r2072584140
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcov/package.nix b/pkgs/by-name/fa/fastcov/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    python3Packages.coverage
> +    libgcc # provide gcov
> +  ];
> +
> +  dontUseCmakeConfigure = true; # cmake is used for testing
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest

`pytestCheckHook` seems to work for me, shouldn't we be using it instead of passing `pytest` directly?
