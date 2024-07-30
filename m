From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: vapoursynth support
Date: Tue, 30 Jul 2024 05:12:50 +0000
Message-ID: <330994.rc1696318605@nixpkgs.nixlore.dev>
In-Reply-To: <330994.rc1696312372@nixpkgs.nixlore.dev>
References: <330994@nixpkgs.nixlore.dev> <330994.rc1696312372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330994#discussion_r1696318605
X-GitHub-Login: FlyingWombat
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

Vapoursynth plugins (only tested lsmash, Av1an's recommended chunking method) don't work without LD_LIBRARY_PATH. Do you want me to include my lsmash derivation here for reference?

Here is an example: `av1an -e x264 -i sample.mkv -o /tmp/sample_enc.mkv -m lsmash`
