From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Sun, 15 Sep 2024 21:57:31 +0000
Message-ID: <342112.rc1760353366@nixpkgs.nixlore.dev>
In-Reply-To: <342112.rc1760263389@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev> <342112.rc1760263389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#discussion_r1760353366
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -123,4 +123,6 @@ let
>      fixedPoints.extends composedExtension passthruFunction
>    );
>  in
> -cudaPackages
> +lib.warnIf (lib.versionOlder cudaVersion "12.0" && config.allowAliases)

I see. I must say I couldn't find any explicit information about gcc11's projected end of life, but I agree we don't need to support it any longer than upstream does.

Regarding updates for cuda11, maybe it doesn't needs any (EDIT: well, except for supporting modern toolchains 🤡): the stack is somewhat rigid and stable, slow to evolve, the newer releases tend to just add support for new devices/features, and most applications (hpc) aren't security-critical...

Regarding users of cuda11, I'm afraid we (I) were rather hasty about discarding e.g. 1<=torch<2 which is used by a substantial amount of research code, and I don't think one could easily build it against cuda12.

Regarding tensorflow... nobody wants to deal with bazel
