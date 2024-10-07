From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: support aarch64-linux
Date: Mon, 07 Oct 2024 03:19:28 +0000
Message-ID: <345217.rc1789423880@nixpkgs.nixlore.dev>
In-Reply-To: <345217.patch.b6459212c91e@nixpkgs.nixlore.dev>
References: <345217@nixpkgs.nixlore.dev> <345217.patch.b6459212c91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345217#discussion_r1789423880
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -381,7 +384,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.lists.optional withInternalOVMF nasm
>      ++ lib.lists.optional withFlask checkpolicy
> -    ++ lib.lists.optional (lib.strings.versionOlder version "4.19") systemdMinimal;
> +    ++ lib.lists.optional (lib.strings.versionOlder version "4.19") systemdMinimal
> +    ++ lib.lists.optional stdenv.targetPlatform.isAarch64 dtc;

`targetPlatform` only applies to compilers. You want either `stdenv.hostPlatform`, which is the platform the resulting package will run on, or `stdenv.buildPlatform`, the platform the build is running on. Probably the former.
