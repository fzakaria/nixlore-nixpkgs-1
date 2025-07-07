From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: fix OpenGL dependencies
Date: Mon, 07 Jul 2025 03:59:18 +0000
Message-ID: <423076.rc2188916457@nixpkgs.nixlore.dev>
In-Reply-To: <423076.rc2188855415@nixpkgs.nixlore.dev>
References: <423076@nixpkgs.nixlore.dev> <423076.rc2188855415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423076#discussion_r2188916457
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -44,6 +46,17 @@ flutter332.buildFlutterApplication (
> [...]
>  
> +    # Provide OpenGL and PulseAudio for the Flutter application.
> +    extraWrapProgramArgs = ''
> +      --set LD_LIBRARY_PATH ${
> +        lib.makeLibraryPath [
> +          mesa
> +          libglvnd
> +          pulseaudio

Ah, my wrapper overwrites the value of `LD_LIBRARY_PATH` which was there. It should append instead of overwriting:

```bash
if [[ $LD_LIBRARY_PATH != *':''/nix/store/kf14sy3jv01zfrq13x5pyzxybrwp14xj-pulseaudio-17.0/lib'':'* ]]; then
    LD_LIBRARY_PATH=$LD_LIBRARY_PATH'/nix/store/kf14sy3jv01zfrq13x5pyzxybrwp14xj-pulseaudio-17.0/lib'
fi

...

export LD_LIBRARY_PATH='/nix/store/w4jg7b7f7kbq5c8xai4wzck3z1y34bih-mesa-25.1.5/lib:/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib:/nix/store/kf14sy3jv01zfrq13x5pyzxybrwp14xj-pulseaudio-17.0/lib'
exec -a "$0" "/nix/store/mvw1nf99z2vb7pr983j51rwi1w009dc2-fluffychat-linux-2.0.0/bin/.fluffychat-wrapped"  "$@"
```
