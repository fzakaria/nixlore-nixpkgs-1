From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: 1.3.8 -> 1.3.9, install `.desktop` entry and icon
Date: Tue, 09 Jan 2024 10:31:11 +0000
Message-ID: <279652.rc1445910850@nixpkgs.nixlore.dev>
In-Reply-To: <279652.rc1445900550@nixpkgs.nixlore.dev>
References: <279652@nixpkgs.nixlore.dev> <279652.rc1445900550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279652#discussion_r1445910850
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -39,6 +39,12 @@ appimageTools.wrapAppImage rec {
>    extraInstallCommands = ''
>      mv $out/bin/bazecor-* $out/bin/bazecor
>  
> +    install -m 444 -D ${src}/Bazecor.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/Bazecor.desktop \
> +      --replace 'Exec=Bazecor' 'Exec=bazecor'
> +
> +    install -m 444 -D ${src}/bazecor.png -t $out/share/pixmaps

It wouldn't be needed if this were a usual `stdenv.mkDerivation`, but this is in a `appimageTools.wrapImage`, and `extraInstallCommands` (via `build-fhsenv-chroot`) is not executed in a context where the cwd contains the `src`, so it is in fact necessary here :+1:
