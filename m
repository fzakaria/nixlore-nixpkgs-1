From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Tue, 02 Dec 2025 22:26:50 +0000
Message-ID: <419046.rc2582970075@nixpkgs.nixlore.dev>
In-Reply-To: <419046.rc2582889734@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev> <419046.rc2582889734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#discussion_r2582970075
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
> @@ -2,76 +2,106 @@
> [...]
>  
>    postFixup = ''
>      # Create symlink for V4l1 compatibility
>      ln -s "$dev/include/libv4l1-videodev.h" "$dev/include/videodev.h"
>    '';
>  
>    nativeBuildInputs = [
> +    clang

Looks like we need it for BPF-related functionality: https://github.com/gjasny/v4l-utils/blob/v4l-utils-1.30.1/meson.build#L86
But since that's disabled in cross environments, clang shouldn't be added to nativeBuildInputs in those.
