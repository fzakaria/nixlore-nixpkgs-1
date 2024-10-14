From: "ohbe1jacobi" <ohbe1jacobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Mon, 14 Oct 2024 00:56:35 +0000
Message-ID: <346285.rc1798647900@nixpkgs.nixlore.dev>
In-Reply-To: <346285.rc1798287495@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.rc1798287495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1798647900
X-GitHub-Login: ohbe1jacobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namida/package.nix b/pkgs/by-name/na/namida/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/meew0/namida.git";
> +    rev = "782ab6baf679f830c4242bf071d8e85743fe77f7";
> +    hash = "sha256-SVFlh603D7mFoN+N4M6v3TXRQWNOV5jMPefmz+qOMQU=";
> +    leaveDotGit = true;
> +    branchName = "namida";
> +  };
> +  nativeBuildInputs = [ git ];

I have written a patch which checks whether the package is within a Nix build environment at build time.  If so, it does not check git for a revision or generate a build time.  Instead these values come from `env` in the `package.nix` file.  I will be submitting a pull request upstream.  This solves both the non-determinism and the need for `leaveDotGit` and `fetchgit`.
