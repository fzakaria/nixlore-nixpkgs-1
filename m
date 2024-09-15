From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add cuda-merged to buildInputs
Date: Sun, 15 Sep 2024 20:06:24 +0000
Message-ID: <342127.rc1760312297@nixpkgs.nixlore.dev>
In-Reply-To: <342127.rc1760276102@nixpkgs.nixlore.dev>
References: <342127@nixpkgs.nixlore.dev> <342127.rc1760276102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342127#discussion_r1760312297
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -141,6 +141,7 @@ goBuild (
>      buildInputs =
>        lib.optionals enableRocm (rocmLibs ++ [ libdrm ])
>        ++ lib.optionals enableCuda [
> +        cudaToolkit

> Also note that this cudaToolkit is local to this file and does not come from elsewhere in nixpkgs, 

Sure this reimplements a part of `cudaPackages.cudatoolkit` from scratch, but the point remains: this only duplicates what is already listed in `buildInputs` right below

> Leaving out a necessary dependency to reduce storage usage defeats the purpose of having ollama-cuda in the first place.

I'm not suggesting to "leave out a necessary dependency", I'm suggesting that all the necessary dependencies had already been provided to the build process, and that there remains a bug in the build process that makes ollama forget some of these dependencies unless you supply the redundant symlinkJoin. This is a bug 🤷🏻
