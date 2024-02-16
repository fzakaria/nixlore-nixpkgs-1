From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] construct: init at 0.1.0
Date: Fri, 16 Feb 2024 03:31:36 +0000
Message-ID: <289114.rc1491918943@nixpkgs.nixlore.dev>
In-Reply-To: <289114.patch.891957097744@nixpkgs.nixlore.dev>
References: <289114@nixpkgs.nixlore.dev> <289114.patch.891957097744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289114#discussion_r1491918943
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/construct/package.nix b/pkgs/by-name/co/construct/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildPhase = ''
> +    make main
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -r bin $out/

Let's follow best practices an run the pre- and post-phase hooks:

```suggestion
    runHook preInstall
    mkdir -p $out/
    cp -r bin $out/
    runHook postInstall
```
