From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: vapoursynth support
Date: Tue, 30 Jul 2024 05:32:40 +0000
Message-ID: <330994.rc1696332444@nixpkgs.nixlore.dev>
In-Reply-To: <330994.rc1696312372@nixpkgs.nixlore.dev>
References: <330994@nixpkgs.nixlore.dev> <330994.rc1696312372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330994#discussion_r1696332444
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
> @@ -40,19 +43,24 @@ symlinkJoin {
> [...]
>          ++ lib.optional withX265 x265
> -        ++ lib.optional withVmaf libvmaf;
> +        ++ lib.optional withVmaf libvmaf
> +        ++ lib.optional withMkvtoolnix mkvtoolnix-cli;
>      in
>      ''
>        wrapProgram $out/bin/av1an \
> +        --prefix LD_LIBRARY_PATH : ${vapoursynth}/lib \

> Do you want me to include my lsmash derivation here for reference?

Sure, that'd be helpful.
