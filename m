From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmg2img: 1.6.7 -> 1.6.7-unstable-2020-12-27
Date: Fri, 01 Nov 2024 10:59:13 +0000
Message-ID: <348765.rc1825699822@nixpkgs.nixlore.dev>
In-Reply-To: <348765.patch.197e68c0d34a@nixpkgs.nixlore.dev>
References: <348765@nixpkgs.nixlore.dev> <348765.patch.197e68c0d34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348765#discussion_r1825699822
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmg2img/package.nix b/pkgs/by-name/dm/dmg2img/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    sed -i "s/1.6.5/${finalAttrs.version}/" dmg2img.c
> +  '';
> +
> +  installPhase = ''
> +    install -D dmg2img vfdecrypt -t $out/bin

```suggestion
    runHook preInstall
    install -D dmg2img vfdecrypt -t $out/bin
    runHook postInstall
```
