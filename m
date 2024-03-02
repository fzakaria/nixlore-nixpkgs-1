From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Sat, 02 Mar 2024 00:19:53 +0000
Message-ID: <291346.rc1509725497@nixpkgs.nixlore.dev>
In-Reply-To: <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev> <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#discussion_r1509725497
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/{bin,lib}
> +      cp $src $out/lib/silverbullet.js
> +      cp ${./silverbullet} $out/bin/silverbullet
> +      substituteInPlace $out/bin/silverbullet \
> +        --replace "%deno%" "${deno}/bin/deno" \
> +        --replace "%silverbulletjs%" "$out/lib/silverbullet.js"
> +      chmod +x $out/bin/silverbullet

```suggestion
      runHook preInstall
      mkdir -p $out/{bin,lib}
      cp $src $out/lib/silverbullet.js
      cp ${./silverbullet} $out/bin/silverbullet
      substituteInPlace $out/bin/silverbullet \
        --replace "%deno%" "${deno}/bin/deno" \
        --replace "%silverbulletjs%" "$out/lib/silverbullet.js"
      chmod +x $out/bin/silverbullet
      runHook postInstall
```

you must run manually run phase hooks when overriding a phase
