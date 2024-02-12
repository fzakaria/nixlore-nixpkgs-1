From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Mon, 12 Feb 2024 06:06:01 +0000
Message-ID: <278529.rc1485775130@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1441159152@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1441159152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1485775130
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share}
> +    make clean
> +    rm -rf *.cpp *.h *.pro
> +    cp -aR . "$out/share/guymager/"
> +    makeWrapper $out/share/guymager/guymager $out/bin/${finalAttrs.meta.mainProgram}

> This specific line goes better at the `postFixup` phase.
> 
 The line to move to `postFixup is only 53 (makeWrapper)?
