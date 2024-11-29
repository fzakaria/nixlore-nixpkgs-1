From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vapoursynth: fix darwin build
Date: Fri, 29 Nov 2024 21:09:56 +0000
Message-ID: <359263.rc1863935904@nixpkgs.nixlore.dev>
In-Reply-To: <359263.rc1863238492@nixpkgs.nixlore.dev>
References: <359263@nixpkgs.nixlore.dev> <359263.rc1863238492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359263#discussion_r1863935904
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-znedi3/package.nix b/pkgs/by-name/va/vapoursynth-znedi3/package.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -D -t $out/lib/vapoursynth vsznedi3${stdenv.hostPlatform.extensions.sharedLibrary}

The file extension is hardcoded in the Makefile: https://github.com/sekrit-twc/znedi3/blob/master/Makefile#L90
