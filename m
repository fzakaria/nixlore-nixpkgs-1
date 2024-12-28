From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 18:06:55 +0000
Message-ID: <368726.rc1898960186@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898940768@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898940768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898960186
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,40 +1,45 @@
> [...]
> +
> +  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/apprt.zig#L72-L76
> +  appRuntime = if stdenv.hostPlatform.isLinux then "gtk" else "none";
> +  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/font/main.zig#L94
> +  fontBackend = if stdenv.hostPlatform.isDarwin then "coretext" else "fontconfig_freetype";
> +  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/renderer.zig#L51-L52
> +  renderer = if stdenv.hostPlatform.isDarwin then "metal" else "opengl";
>  in

> I don't think that letting the user modify these options really adds anything but more work for us (or the Ghostty developers) when people inevitably choose incompatible or non-functional combinations and then report bugs.

While I very much disagree with this (people can already set these flags with `zigBuildFlags` or when compiling manually and do the same thing...plus I don't think making it easier to play around with these options will actually influence people to go enable them and then complain here or upstream when they're clearly not supported defaults) these options *aren't* able to be modified by the user already. Previously they were, but after conversation with @pluiedev they're now in this `let ...; in` block

The main goal here is to avoid dumping all of our dependencies into broad `isDarwin` and `isLinux` checks, especially when in the future more backends/platforms may be supported, which features/dependencies overlapping between
