From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: fix OpenGL dependencies
Date: Mon, 07 Jul 2025 03:38:38 +0000
Message-ID: <423076.rc2188900750@nixpkgs.nixlore.dev>
In-Reply-To: <423076.rc2188855415@nixpkgs.nixlore.dev>
References: <423076@nixpkgs.nixlore.dev> <423076.rc2188855415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423076#discussion_r2188900750
X-GitHub-Login: Aleksanaa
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

> See `./result/bin/fluffychat`, it's already there.

```
if [[ $LD_LIBRARY_PATH != *':''/nix/store/kf14sy3jv01zfrq13x5pyzxybrwp14xj-pulseaudio-17.0/lib'':'* ]]; then
    LD_LIBRARY_PATH=$LD_LIBRARY_PATH'/nix/store/kf14sy3jv01zfrq13x5pyzxybrwp14xj-pulseaudio-17.0/lib'
fi
```

Before applying your patch.
