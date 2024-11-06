From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydraAntLogger: make deterministic and clean up
Date: Wed, 06 Nov 2024 19:47:54 +0000
Message-ID: <278740.rc1831621416@nixpkgs.nixlore.dev>
In-Reply-To: <278740.rc1831591288@nixpkgs.nixlore.dev>
References: <278740@nixpkgs.nixlore.dev> <278740.rc1831591288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278740#discussion_r1831621416
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/hydra-ant-logger/default.nix b/pkgs/development/libraries/java/hydra-ant-logger/default.nix
> @@ -8,19 +14,30 @@ stdenv.mkDerivation {
> [...]
> +    ant
> +    runHook postBuild
> +  '';
>  
>    installPhase = ''
> -    mkdir -p $out/share/java
> -    cp -v *.jar $out/share/java
> +    runHook preBuild

Thanks for catching this, will make a followup PR
