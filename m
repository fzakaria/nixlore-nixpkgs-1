From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Sat, 16 Nov 2024 15:50:07 +0000
Message-ID: <353610.rc1845008848@nixpkgs.nixlore.dev>
In-Reply-To: <353610.rc1844995446@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev> <353610.rc1844995446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#discussion_r1845008848
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/runc/default.nix b/pkgs/applications/virtualization/runc/default.nix
> @@ -35,7 +35,7 @@ buildGoModule rec {
>    buildPhase = ''
>      runHook preBuild
>      patchShebangs .
> -    make ${toString makeFlags} runc man
> +    make ${toString makeFlags} runc man SHELL=$(command -v bash)

The suggested modification is wrong. `stdenv.shell` will be picked from `hostPlatform` instead of `buildPlatform` as it's not altered in scope (because it's not in `nativeBuildInputs`, `depsBuildBuild`, etc), thus breaking cross compilation. See https://nixos.org/manual/nixpkgs/unstable/#chap-cross
