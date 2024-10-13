From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Sun, 13 Oct 2024 12:03:40 +0000
Message-ID: <346285.rc1798287495@nixpkgs.nixlore.dev>
In-Reply-To: <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1798287495
X-GitHub-Login: maevii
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

This should likely be addressed upstream so we can use `fetchFromGitHub` instead. The package is also non-deterministic since its outputs differ [based on time of compilation](https://github.com/meew0/namida/blob/782ab6baf679f830c4242bf071d8e85743fe77f7/build.rs#L12-L16), which needs to be addressed before it can be added to nixpkgs.
