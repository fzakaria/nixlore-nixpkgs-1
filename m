From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Sun, 04 Feb 2024 20:02:55 +0000
Message-ID: <286267.rc1477430251@nixpkgs.nixlore.dev>
In-Reply-To: <286267.rc1477429766@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev> <286267.rc1477429766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1477430251
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/20.nix b/pkgs/development/compilers/openjdk/openjfx/20.nix
> @@ -93,14 +93,14 @@ in makePackage {
> [...]
>      find "$out" -name \*.so | while read lib; do
>        new_refs="$(patchelf --print-rpath "$lib" | perl -pe 's,:?\Q$ENV{openjdkOutPath}\E[^:]*,,')"
>        patchelf --set-rpath "$new_refs" "$lib"
>      done
>    '';
>  
> -  disallowedReferences = [ openjdk17_headless openjdk19_headless ];
> +  disallowedReferences = [ openjdk17_headless openjdk20_headless ];

Right now it refuses to evaluate because openjdk20 is marked as insecure. The reason why I changed the derivation to use openjdk20 to match was so that if someone wanted to use openjfx20, they just need to mark openjdk20 as allowed instead of needing to specifically allow both.

I can explicitly mark them as insecure if wanted though. Will check how the older EOL versions do it.
