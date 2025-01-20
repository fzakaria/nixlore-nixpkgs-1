From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 21:48:51 +0000
Message-ID: <373107.rc1922867566@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921665599@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921665599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1922867566
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -56,19 +59,43 @@ buildDotnetModule rec {
>      # Dependencies of nuget packages w/ native binaries
>      (lib.getLib stdenv.cc.cc)
>      fontconfig
> +
> +    # autoPatchcil
> +    glibc # libdl
> +    gtk3 # libglib-2.0.so.0 libgobject-2.0.so.0 libgtk-3.so.0 libgdk-3.so.0
> +    libGL # libGL.so.1

And that goes back to my original point a bit. Not having an escape hatch or a way to control how these overrides are applied is orthogonal to nix.

Even if it were a transitive dependency like `libX11` is to `SDL2`, one could still replace it by doing `pkg.override { SDL2 = pkgs.SDL2.override { libX11 = ...; }; }`, but the way it is right now is nothing like anything in nixpkgs and causes more problems than it is worth imo.
With `autoPatchcilHook` there shouldn't be a need for these overrides since things won't pass by unnoticed anymore and then we can slowly start replacing avalonia with a nixpkgs source built one so that autoPatchcil doesn't detect it either. But the overrides was a nice stopgap solution for the time where we didn't have these things.
