From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revolver: init at 0.2.4-unstable-2020-09-30
Date: Sun, 21 Jul 2024 19:27:50 +0000
Message-ID: <327424.rc1685799128@nixpkgs.nixlore.dev>
In-Reply-To: <327424.patch.51b146b238ac@nixpkgs.nixlore.dev>
References: <327424@nixpkgs.nixlore.dev> <327424.patch.51b146b238ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327424#discussion_r1685799128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revolver/package.nix b/pkgs/by-name/re/revolver/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    revolver --help
> +
> +    runHook postInstallCheck
> +  '';

```suggestion
  installCheckPhase = ''
    runHook preInstallCheck

    PATH=$PATH:$out/bin revolver --help

    runHook postInstallCheck
  '';
```
