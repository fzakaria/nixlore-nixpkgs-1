From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decent-sampler: 1.9.4 -> 1.10.0
Date: Mon, 26 Feb 2024 02:05:22 +0000
Message-ID: <291377.rc1501969890@nixpkgs.nixlore.dev>
In-Reply-To: <291377.patch.35f73ca4318b@nixpkgs.nixlore.dev>
References: <291377@nixpkgs.nixlore.dev> <291377.patch.35f73ca4318b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291377#discussion_r1501969890
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -10,22 +12,40 @@
> [...]
>      installPhase = ''
>        runHook preInstall
>  
>        install -Dm755 DecentSampler $out/bin/decent-sampler
> +      install -Dm755 DecentSampler.so -t $out/lib/vst
> +      install -d "$out/lib/vst3" && cp -r "DecentSampler.vst3" $out/lib/vst3
> +      install -Dm444 ${icon} $out/share/pixmaps/decent-sampler.png
> +      install -Dm444 "${desktopItem}/share/applications/"* -t $out/share/applications/

```suggestion
```
