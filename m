From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 16:39:26 +0000
Message-ID: <307833.rc1585183841@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585183841
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -95,6 +99,8 @@ let
>      url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
>      hash = "sha256-aMrp0Uff4c3ICRn4S6zedf6Q4Mc0/duBhKwKgYgMXVU=";
>    };
> +  BLENDER_EXE =
> +    if stdenv.isDarwin then "Applications/Blender.app/Contents/MacOS/Blender" else "bin/blender";

The `zoom-us` package uses `makeWrapper` in the `postFixup` phase to create `bin/zoom` (see [`…/zoom-us/default.nix:155`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/zoom-us/default.nix#L155) which will also help with nix programs (like `nix run`) that use `meta.mainProgram`. What are your thoughts on this, @gador ?
