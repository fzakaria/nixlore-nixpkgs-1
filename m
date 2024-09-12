From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Thu, 12 Sep 2024 00:56:01 +0000
Message-ID: <341279.rc1755927715@nixpkgs.nixlore.dev>
In-Reply-To: <341279.r2299019795@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.r2299019795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1755927715
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/klong/default.nix b/pkgs/development/interpreters/klong/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m 555 -Dt $out/bin kg kplot
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -m 555 -Dt $out/bin kg kplot
    runHook postInstall
  '';
```
