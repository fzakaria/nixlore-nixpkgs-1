From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cutensor: 1.7.0 -> 2.0.2.4
Date: Tue, 23 Jul 2024 13:56:53 +0000
Message-ID: <324674.rc1688115816@nixpkgs.nixlore.dev>
In-Reply-To: <324674.rc1673218733@nixpkgs.nixlore.dev>
References: <324674@nixpkgs.nixlore.dev> <324674.rc1673218733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324674#discussion_r1688115816
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
> @@ -96,11 +97,14 @@ let
> [...]
>      (attrsets.attrByPath [
>        pname
>        redistArch
> -    ] null feature) != null;
> +    ] null feature) != null
> +
> +    # NOTE: This is an ad hoc hack; manifest schemas do not support version constraints yet
> +    && !(lib.versionOlder cudaVersion "11.0" && lib.versionAtLeast redistrib.${pname}.version "2.0.2");

Btw older versions of cutensor are apparently broken too: https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fk4s2k2ilxf4h5rj70jm13ip7kzbyr3pl-libcutensor-1.5.0.3.drv/log?via-job=6bd1847f-fca5-4a9a-b3d4-4fac2eeba5a0
