From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galaxis: 1.10 -> 1.11
Date: Mon, 04 Mar 2024 07:48:31 +0000
Message-ID: <292924.rc1510709160@nixpkgs.nixlore.dev>
In-Reply-To: <292924.patch.a9909db7515d@nixpkgs.nixlore.dev>
References: <292924@nixpkgs.nixlore.dev> <292924.patch.a9909db7515d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292924#discussion_r1510709160
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galaxis/package.nix b/pkgs/by-name/ga/galaxis/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i -E '/[[:space:]]*xmlto/ s|xmlto|xmlto --skip-validation|' Makefile
> +  '';
> +
> +  # This is better than sed-patch the Makefile
> +  installPhase = ''
> +    runHook Install

```suggestion
    runHook preInstall
```
