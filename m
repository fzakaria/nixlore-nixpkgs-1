From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Tue, 21 Jan 2025 15:10:25 +0000
Message-ID: <373107.rc1923901204@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921665599@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921665599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1923901204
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


> I'm 100% onboard with an escape hatch, and/or making overrides more amenable to customisation in packages.  
> 
> The one problem we've hit so far could have been worked around easily with an escape hatch, but also I'm not mad that we hit it because it showed an interesting problem (quirk?) with an upstream release.
> 
> In any case, I think that's out of scope for this PR.

Yes, I have an idea that might change how nuget dependencies work which will allow people to more easily patch/modify them before they're used in the build process.
I plan to make something similar to `fetchNpmDeps`/`fetchYarmDeps` so that users can add `fixupPhase`s, hooks, and other things, and then the current overrides could be turned into hooks or something similar.
I'll make a PR for it eventually but it will be quite a significant change.
