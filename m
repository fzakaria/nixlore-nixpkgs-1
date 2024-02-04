From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Sun, 04 Feb 2024 20:06:03 +0000
Message-ID: <286267.rc1477430731@nixpkgs.nixlore.dev>
In-Reply-To: <286267.rc1477429766@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev> <286267.rc1477429766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1477430731
X-GitHub-Login: thiagokokada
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

I think marking this explicitly as insecure helps us when we eventually want to do a clean-up.
