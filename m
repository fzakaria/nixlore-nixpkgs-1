From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdos: init at 8
Date: Sat, 18 May 2024 23:13:46 +0000
Message-ID: <312710.rc1605910074@nixpkgs.nixlore.dev>
In-Reply-To: <312710.patch.6022f4ef5740@nixpkgs.nixlore.dev>
References: <312710@nixpkgs.nixlore.dev> <312710.patch.6022f4ef5740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312710#discussion_r1605910074
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdos/package.nix b/pkgs/by-name/hd/hdos/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    makeWrapper ${openjdk11}/bin/java $out/bin/hdos \

```suggestion
    makeWrapper ${lib.getExe openjdk11} $out/bin/hdos \
```
