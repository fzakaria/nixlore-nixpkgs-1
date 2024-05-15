From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miracode: init at 1.0
Date: Wed, 15 May 2024 16:39:05 +0000
Message-ID: <311743.rc1601952199@nixpkgs.nixlore.dev>
In-Reply-To: <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
References: <311743@nixpkgs.nixlore.dev> <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311743#discussion_r1601952199
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miracode/package.nix b/pkgs/by-name/mi/miracode/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  unpackCmd = ''cp "$curSrc" $(basename $curSrc)'';
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 -t $out/share/fonts/truetype *.ttf

```suggestion
    mkdir -p $out/share/fonts/truetype
    ln -s $src $out/share/fonts/truetype/Miracode.ttf
```
