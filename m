From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miracode: init at 1.0
Date: Thu, 16 May 2024 08:32:24 +0000
Message-ID: <311743.rc1602871391@nixpkgs.nixlore.dev>
In-Reply-To: <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
References: <311743@nixpkgs.nixlore.dev> <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311743#discussion_r1602871391
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miracode/package.nix b/pkgs/by-name/mi/miracode/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/fonts/truetype
> +    ln -s $src $out/share/fonts/truetype/Miracode.ttf

```suggestion
    install -Dm644 $src $out/share/fonts/truetype/Miracode.ttf
```

(No need to mkdir)

Don't use `ln`, as we don't want the final package to depend on `src`
