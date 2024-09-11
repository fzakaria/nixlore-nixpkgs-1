From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awakened-poe-trade: init at 3.25.102
Date: Wed, 11 Sep 2024 21:15:14 +0000
Message-ID: <341252.rc1755635624@nixpkgs.nixlore.dev>
In-Reply-To: <341252.r2298682900@nixpkgs.nixlore.dev>
References: <341252@nixpkgs.nixlore.dev> <341252.r2298682900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341252#discussion_r1755635624
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awakened-poe/package.nix b/pkgs/by-name/aw/awakened-poe/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +    --replace 'Exec=AppRun' 'Exec=${pname}'
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +        makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +    --add-flags $out/share/${pname}/resources/app.asar \

```suggestion
    --add-flags $out/share/awakened-poe/resources/app.asar \
```
