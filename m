From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 15:26:17 +0000
Message-ID: <368726.rc1898942101@nixpkgs.nixlore.dev>
In-Reply-To: <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898942101
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -60,6 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  # Avoid using runtime hacks to help find X11
> +  postPatch = lib.optionalString (appRuntime == "gtk") ''
> +    substituteInPlace src/apprt/gtk/x11.zig \
> +      --replace-warn 'std.DynLib.open("libX11.so");' 'std.DynLib.open("${lib.getLib libX11}/lib/libX11.so");'
> +  '';
> +

I'm going to submit a PR soon to add a build option to specify the location of `libX11.so`. That way in the future we don't need to patch the code.
