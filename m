From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 21:13:57 +0000
Message-ID: <412473.rc2116670110@nixpkgs.nixlore.dev>
In-Reply-To: <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev> <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473#discussion_r2116670110
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace install.sh --replace /usr/local $out
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/opt
> +    mkdir -p $out/bin
> +    ./install.sh
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
 
    ./install.sh
    
    runHook postInstall
  '';
```
I bleieve the directories creation is already handled by `mkdir -p` within the script
