From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: fix build
Date: Thu, 16 May 2024 11:07:44 +0000
Message-ID: <312020.rc1603142331@nixpkgs.nixlore.dev>
In-Reply-To: <312020.patch.74e18ebb6285@nixpkgs.nixlore.dev>
References: <312020@nixpkgs.nixlore.dev> <312020.patch.74e18ebb6285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312020#discussion_r1603142331
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,4 +1,16 @@
> [...]
> +, makeWrapper
> +, stdenv
> +
> +, # dependencies
> +  libglvnd
> +, udev
> +, xorg
> +}:

```suggestion

, gamemodeSupport ? stdenv.isLinux
, textToSpeechSupport ? stdenv.isLinux
, additionalLibs ? [ ]
}:

let
  runtimeLibs = [
    libglvnd
    libpulseaudio
    udev
    xorg.libXxf86vm
  ]
  ++ lib.optional gamemodeSupport gamemode.lib
  ++ lib.optional textToSpeechSupport flite
  ++ additionalLibs;
in

```

Taking inspiration from the [Prismlauncher wrapper](https://github.com/NixOS/nixpkgs/blob/1863d9cfeb0a36da5ff3a2896eb7ed9c7a7d6f77/pkgs/games/prismlauncher/wrapper.nix#L91), we can extract the necessary libs into one single `runtimeLibs`. Also, by adding an `additionalLibs` list, we can easily add new libraries without having to override the entire wrapper.
