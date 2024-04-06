From: "Eggflaw" <Eggflaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sat, 06 Apr 2024 13:07:00 +0000
Message-ID: <297426.rc1554584293@nixpkgs.nixlore.dev>
In-Reply-To: <297426.rc1554560120@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.rc1554560120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1554584293
X-GitHub-Login: Eggflaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  # Build fails if this is false
> +  dontUseCmakeConfigure = true;
> +
> +  nativeBuildInputs = [ cmake ]
> +    ++ lib.optional stdenv.isLinux gcc9;

Yes, the build fails to compile on version 13 so I used gcc9 because that is what is used on github actions of the [project](https://github.com/JohnnyMorganz/luau-lsp/actions/runs/8137576413/job/22236258736#step:3:7)
