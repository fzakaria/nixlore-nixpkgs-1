From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: 10.0.8 -> 10.0.9
Date: Sat, 23 Dec 2023 06:43:00 +0000
Message-ID: <275934.rc1435504728@nixpkgs.nixlore.dev>
In-Reply-To: <275934.patch.8fec2c0ae763@nixpkgs.nixlore.dev>
References: <275934@nixpkgs.nixlore.dev> <275934.patch.8fec2c0ae763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275934#discussion_r1435504728
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -1,101 +1,100 @@
> [...]
> -    wrapProgram "$out/bin/pharo" --set LD_LIBRARY_PATH "${library_path}"
> +    installPhase = ''
> +      runHook preInstall
>  
> -    runHook postInstall
> -  '';
> +      cmake --build . --target=install
> +      mkdir -p "$out/lib"

You can add multiple dirs to create with one single call to mkdir
