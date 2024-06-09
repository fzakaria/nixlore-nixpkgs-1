From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numi: init at 3.32.721
Date: Sun, 09 Jun 2024 06:29:02 +0000
Message-ID: <318359.rc1632183458@nixpkgs.nixlore.dev>
In-Reply-To: <318359.patch.922322cf5eae@nixpkgs.nixlore.dev>
References: <318359@nixpkgs.nixlore.dev> <318359.patch.922322cf5eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318359#discussion_r1632183458
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numi/package.nix b/pkgs/by-name/nu/numi/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications/Numi.app"
> +    cp -R . "$out/Applications/Numi.app"
> +
> +    runHook postInstall
> +  '';

```suggestion
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/Applications
    cp -R *.app $out/Applications

    runHook postInstall
  '';
```
