From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readeck: init at 0.14.0
Date: Mon, 27 May 2024 16:02:45 +0000
Message-ID: <315096.rc1616228549@nixpkgs.nixlore.dev>
In-Reply-To: <315096.patch.da1c83a15004@nixpkgs.nixlore.dev>
References: <315096@nixpkgs.nixlore.dev> <315096.patch.da1c83a15004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315096#discussion_r1616228549
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    runHook preBuild
> +    make build
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp dist/readeck $out/bin

I think you can use `install` and get rid of `mkdir` and `cp`.
