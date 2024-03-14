From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkpointBuildTools.prepareCheckpointBuild: stop at `installPhase`
Date: Thu, 14 Mar 2024 07:36:20 +0000
Message-ID: <295594.rc1524363755@nixpkgs.nixlore.dev>
In-Reply-To: <295594.rc1523657604@nixpkgs.nixlore.dev>
References: <295594@nixpkgs.nixlore.dev> <295594.rc1523657604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295594#discussion_r1524363755
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -53,7 +53,12 @@ rec {
>        mkdir -p $out/outputs
>        cp -r ./* $out/outputs/
>        runHook postCheckpointInstall
> +      unset postPhases

> `preInstallPhases` has no effect, because the Phase is already over

`preInstallPhases` and `postInstallPhases` both lost their effects because `runHook preInstall` and `runHook postInstall` are not included in the overridden `installPhase`.
