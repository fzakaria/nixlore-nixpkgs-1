From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: Replace vendored Qt plugins with symlinks
Date: Wed, 06 Dec 2023 16:48:49 +0000
Message-ID: <271923.rc1417656318@nixpkgs.nixlore.dev>
In-Reply-To: <271923.rc1413198149@nixpkgs.nixlore.dev>
References: <271923@nixpkgs.nixlore.dev> <271923.rc1413198149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271923#discussion_r1417656318
X-GitHub-Login: ConnorBaker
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

I think that should be preferred, unless it would be much more effort than what is done for this currently (a more general feature of dropping vendor dependencies vs. a bug-fix for `nsys-ui`). Thoughts, @graham33?
