From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volatility2-bin: init at 2.6.1
Date: Wed, 05 Feb 2025 01:41:12 +0000
Message-ID: <379461.rc1942134100@nixpkgs.nixlore.dev>
In-Reply-To: <379461.patch.4bb0cf44b826@nixpkgs.nixlore.dev>
References: <379461@nixpkgs.nixlore.dev> <379461.patch.4bb0cf44b826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379461#discussion_r1942134100
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volatility2-bin/package.nix b/pkgs/by-name/vo/volatility2-bin/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase = ''
> +    install $src/volatility_2.6_${suffix} -m 555 -p -D -T $out/bin/volatility2
> +    ln -s $out/bin/volatility2 $out/bin/vol2
> +    chmod 555 $out/bin/vol2
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install $src/volatility_2.6_${suffix} -m 555 -p -D -T $out/bin/volatility2
    ln -s $out/bin/volatility2 $out/bin/vol2
    chmod 555 $out/bin/vol2
    runHook postInstall
  '';
```
