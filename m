From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Mon, 11 Dec 2023 22:12:15 +0000
Message-ID: <267247.rc1423182729@nixpkgs.nixlore.dev>
In-Reply-To: <267247.patch.d6c198a5d95f@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev> <267247.patch.d6c198a5d95f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1423182729
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -44,4 +44,24 @@ final: _: {
> [...]
> +            name = "auto-add-cuda-compat-runpath-hook";
> +            substitutions = {
> +              libcudaPath = "${cuda_compat}/compat";
> +            };
> +          }
> +          ./auto-add-cuda-compat-runpath.sh
> +      )
> +      {};

Just a thought: _maybe_ we don't want the directly-linked `cuda_compat` to take precedence over the impure path. Rather, we want the impure path to also contain a cuda_compat. I.e. we want jetpack-nixos to deploy the compat libcuda, and we want the wrappers for ubuntu to also prefer the compat library over normal one

Here's how it goes (well, it's all assumptions): we always want to use the newest possible `cuda_compat`. We're going to link one directly through DT_RUNPATH at build time, which we expect to be newer than libcuda in the jetpack Ubuntu installation. However, a year or a few down the line, we might want to reuse a package built from an old nixpkgs revision. It conceivable that we'd be running a much newer kernel module, one for which `cuda_compat `in the runpath would be too old. Then we just deploy a newer cuda_compat on our jetpack-nixos and make the app use it. We could do that via LD_LIBRARY_PATH/LD_PRELOAD, or we could try to give the impure runpath higher priority. The latter might hypothetically break because it could rely on a newer libc/libstdc++, but in practice nvidia seems to always link old versions. `LD_*` are always an option
