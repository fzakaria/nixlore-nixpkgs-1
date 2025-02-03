From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] code-cursor: add darwin
Date: Mon, 03 Feb 2025 05:09:22 +0000
Message-ID: <379019.rc1938787615@nixpkgs.nixlore.dev>
In-Reply-To: <379019.patch.531eaa793a92@nixpkgs.nixlore.dev>
References: <379019@nixpkgs.nixlore.dev> <379019.patch.531eaa793a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379019#discussion_r1938787615
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -5,93 +5,143 @@
> [...]
>  
> -  wrappedAppImage = appimageTools.wrapType2 { inherit version pname src; };
> +  wrappedAppimage = appimageTools.wrapType2 {
> +    inherit version pname;
> +    src = source;
> +  };
>  
> -  appimageInstall = ''

`appimageInstall` was written as a function in the let block with the idea we would have linux and darwin functions and call them conditionally for the installPhase; it proved better to unify the `installPhase` with conditional content. Ignore the pink removals and read the green additions from here to the end of the install phase.
