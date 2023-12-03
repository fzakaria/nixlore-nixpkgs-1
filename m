From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: Replace vendored Qt plugins with symlinks
Date: Sun, 03 Dec 2023 20:12:17 +0000
Message-ID: <271923.rc1413198776@nixpkgs.nixlore.dev>
In-Reply-To: <271923.rc1413198149@nixpkgs.nixlore.dev>
References: <271923@nixpkgs.nixlore.dev> <271923.rc1413198149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271923#discussion_r1413198776
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -252,13 +252,21 @@ backendStdenv.mkDerivation rec {
>        mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
>        mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64
>        rm $out/host-linux-x64/libstdc++.so*
> +
>      ''}
>        ${lib.optionalString (lib.versionAtLeast version "11.8")

Or, rather, we only remove the Qt libs and let patchelf sort out dependencies from 12.x onwards, so I think it only makes sense to do this symlinking for 12.x to avoid having a mixture some libraries copied in and some symlinked.
