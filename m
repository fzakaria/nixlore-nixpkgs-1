From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequential: init at 2.6.0
Date: Fri, 16 May 2025 09:21:34 +0000
Message-ID: <405429.rc2092684382@nixpkgs.nixlore.dev>
In-Reply-To: <405429.patch.6983559ede0d@nixpkgs.nixlore.dev>
References: <405429@nixpkgs.nixlore.dev> <405429.patch.6983559ede0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405429#discussion_r2092684382
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequential/package.nix b/pkgs/by-name/se/sequential/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      hash = "sha256-tgpzMAHw266UhKo43GIHFCx/SDq/zIJkWz1TPYTeTzI=";
> +    };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications/Sequential.app
> +    cp -R Sequential.app $out/Applications

You can link the executable to $out/bin and set mainProgram, to make it able to run with `nix run`
