From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-env-json: init at 0.9.1
Date: Sat, 23 Nov 2024 12:16:11 +0000
Message-ID: <358140.rc1855183570@nixpkgs.nixlore.dev>
In-Reply-To: <358140.rc1855178070@nixpkgs.nixlore.dev>
References: <358140@nixpkgs.nixlore.dev> <358140.rc1855178070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358140#discussion_r1855183570
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-env-json/package.nix b/pkgs/by-name/ba/bash-env-json/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bash-env-json $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/bash-env-json --set PATH ${

> One should always try to use --set instead of --prefix because you shouldn't rely on the user profile environment variables.

is a good point, but in fact, many people don't write this list in full, or make a mistake in upgrade, and in some cases (that I don’t know about) it will call the executable specified by the parameter. So overall I don't want to have this kind of trouble.
