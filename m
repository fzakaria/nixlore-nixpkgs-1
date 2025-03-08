From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arsenik: init at 0.2.0
Date: Sat, 08 Mar 2025 21:26:23 +0000
Message-ID: <386205.rc1986157901@nixpkgs.nixlore.dev>
In-Reply-To: <386205.patch.7ead09c51028@nixpkgs.nixlore.dev>
References: <386205@nixpkgs.nixlore.dev> <386205.patch.7ead09c51028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386205#discussion_r1986157901
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arsenik/package.nix b/pkgs/by-name/ar/arsenik/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    cp -r kanata $out/share/arsenik
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/share
    cp -r kanata $out/share/arsenik

    runHook postInstall
  '';
```
