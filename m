From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Tue, 27 May 2025 08:33:07 +0000
Message-ID: <411069.rc2108581610@nixpkgs.nixlore.dev>
In-Reply-To: <411069.rc2107601884@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev> <411069.rc2107601884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#discussion_r2108581610
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniaudio/package.nix b/pkgs/by-name/mi/miniaudio/package.nix
> @@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out
> +    mkdir -p $out/include
>      cp -r $src/* $out/
> +    cp -r $src/miniaudio.h $out/include/

`-r` stands for `recursive` and is meant for copying all files in folders. This is not a folder, so `-r` has no effect. Only the single `.h` file will be copied.

You're not moving it, btw, you're copying it.

Disclaimer: I know nothing about the substance of the PR or the subject matter, so can't offer anything valuable other than these nitpicks :D
