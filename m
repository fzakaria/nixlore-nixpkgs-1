From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcool-qingke-huangyou: init at 1.000
Date: Thu, 11 Jun 2026 09:28:40 +0000
Message-ID: <422006.rc3394771551@nixpkgs.nixlore.dev>
In-Reply-To: <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
References: <422006@nixpkgs.nixlore.dev> <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422006#discussion_r3394771551
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix b/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-xIIDP8gCtwNtY6AReeuLZSbnDXczS5ycObP3EKxk+hU=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 fonts/*.ttf -t $out/share/fonts/truetype/
> +    runHook postInstall
> +  '';

now that we have a font install hook, let's use it
```suggestion
  nativeBuildInputs = [ installFonts ];
```
