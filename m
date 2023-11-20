From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Mon, 20 Nov 2023 22:06:09 +0000
Message-ID: <261798.rc1399809684@nixpkgs.nixlore.dev>
In-Reply-To: <261798.rc1399779086@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.rc1399779086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1399809684
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28837,12 +28827,15 @@ with pkgs;
> [...]
> +    pname = "systemd-minimal-libs";
> +    buildLibsOnly = true;
>    };
>  
>    udev =
>      if (with stdenv.hostPlatform; isLinux && isStatic) then libudev-zero
> -    else systemd; # TODO: change to systemdMinimal
> +    else systemdLibs;

@blitz thoughts?
