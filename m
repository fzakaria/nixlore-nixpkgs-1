From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:39:47 +0000
Message-ID: <336824.rc1729438073@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1729424128@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1729424128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729438073
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +        )
> +        libX11
> +        libICE
> +        libSM
> +        libXcursor
> +        libXrandr
> +        libXext
> +        libXi

They might not actually need to be `buildInputs` at all.  Avalonia just `dlopen`s these from string literals, so it's patching in the full paths.

```
          substituteInPlace src/Avalonia.X11/ICELib.cs \
            --replace-fail '"libICE.so.6"' '"${lib.getLib libICE}/lib/libICE.so.6"'
          substituteInPlace src/Avalonia.X11/SMLib.cs \
            --replace-fail '"libSM.so.6"' '"${lib.getLib libSM}/lib/libSM.so.6"'
          substituteInPlace src/Avalonia.X11/XLib.cs \
            --replace-fail '"libX11.so.6"' '"${lib.getLib libX11}/lib/libX11.so.6"' \
            --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
            --replace-fail '"libXext.so.6"' '"${lib.getLib libXext}/lib/libXext.so.6"' \
            --replace-fail '"libXi.so.6"' '"${lib.getLib libXi}/lib/libXi.so.6"' \
            --replace-fail '"libXcursor.so.1"' '"${lib.getLib libXcursor}/lib/libXcursor.so.1"'
```

Maybe there's a cleverer way to do something like RPATH with `DllImport`?

~I do also need to check that these dependencies get picked up by nix, since they're probably in a UTF16 string somewhere.  I'm sure if nix can handle that.~ I checked this and the paths are not UTF16, so it seems okay.
