From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Tue, 02 Dec 2025 21:49:19 +0000
Message-ID: <419046.rc2582889734@nixpkgs.nixlore.dev>
In-Reply-To: <419046.patch.f70702ebb5a0@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev> <419046.patch.f70702ebb5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#discussion_r2582889734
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

Why do we require clang rather than use whatever the stdenv provides?
