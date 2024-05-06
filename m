From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Mon, 06 May 2024 19:05:01 +0000
Message-ID: <309064.rc1591437370@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1591018554@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1591018554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1591437370
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41186,4 +41184,22 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  ### BY-NAME
> +
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {

> Is there any particular reason why it's been moved to the bottom of the file?

By personal choice.
Since the old hierarchy is deprecated, but it can still be needed in things like these, it is cleaner to segregate the old hierarchy from the new.

Also, we know well that `all-packages.nix` is too prone to merge conflicts sometimes, and this reduces conflicts a little bit.

> (Asking because `shaderc-changes.patch` is also a thing on PCSX2 (#305509), and I didn't know about `excludes`, so I'm wondering whether to do the exact same thing with PCSX2.)

This is way better than vendoring a modified patch ourselves, given that this patch can be fetched instead.

> and the overwrite should also really be in the package file

I  believe it betrays the intention of the input parameters in the package file. If I am passing the unpatched `shaderc` as an input library, it makes little sense to modify it internally and recompile it.
It is more natural to pass the patched `shaderc` as input instead.

(We can call this "one package, one build step".)
