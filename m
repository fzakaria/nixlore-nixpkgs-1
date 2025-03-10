From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] xdg-desktop-portal: 1.18.4 -> 1.20.0
Date: Mon, 10 Mar 2025 14:19:04 +0000
Message-ID: <387894.rc1987384431@nixpkgs.nixlore.dev>
In-Reply-To: <387894.patch.98b086d6d318@nixpkgs.nixlore.dev>
References: <387894@nixpkgs.nixlore.dev> <387894.patch.98b086d6d318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387894#discussion_r1987384431
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -118,25 +107,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    mesonFlags =
>      [
>        "--sysconfdir=/etc"
>        "-Dinstalled-tests=true"
>        "-Dinstalled_test_prefix=${placeholder "installedTests"}"
> +      "-Ddocumentation=disabled" # pulls in a whole lot of extra stuff

Looks like this removes the D-Bus API docs. Not ideal but the extra closure is probably not worth it.
