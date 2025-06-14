From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antonio-font: init at unstable-2013-11-21
Date: Sat, 14 Jun 2025 06:29:30 +0000
Message-ID: <416598.rc2146535482@nixpkgs.nixlore.dev>
In-Reply-To: <416598.patch.875d01752204@nixpkgs.nixlore.dev>
References: <416598@nixpkgs.nixlore.dev> <416598.patch.875d01752204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416598#discussion_r2146535482
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antonio-font/package.nix b/pkgs/by-name/an/antonio-font/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "4b3e07ab5647a613931153a09067a785f54b980a";
> +    hash = "sha256-/mlVAEMkhmj6NUcAa9HHtpWw4lS5ze9IXw9IsrHd2J0=";
> +  };
> +
> +  buildPhase = ''
> +    mkdir -p $out/share/fonts/truetype
> +    cp $src/{Bold,Light,Regular}/*.ttf $out/share/fonts/truetype
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/fonts/truetype
    cp $src/{Bold,Light,Regular}/*.ttf $out/share/fonts/truetype
    runHook postInstall
  '';
```
