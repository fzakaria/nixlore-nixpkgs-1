From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: Fix packaging issues
Date: Sun, 02 Mar 2025 18:02:15 +0000
Message-ID: <385790.rc1976682956@nixpkgs.nixlore.dev>
In-Reply-To: <385790.rc1976367697@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev> <385790.rc1976367697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790#discussion_r1976682956
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -55,13 +55,6 @@ let
>      url = "https://cdn.openttd.org/openmsx-releases/0.4.2/openmsx-0.4.2-all.zip";
>      sha256 = "sha256-Cgrg2m+uTODFg39mKgX+hE8atV7v5bVyZd716vSZB8M=";
>    };
> -
> -  playmidi = writeScriptBin "playmidi" ''
> -    #!${runtimeShell}
> -    trap "${procps}/bin/pkill fluidsynth" EXIT
> -    ${fluidsynth}/bin/fluidsynth -a ${audioDriver} -i ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 $*

> `withFluidSynth` can also be removed.

Sure? It still controls what goes into `buildInputs`.
