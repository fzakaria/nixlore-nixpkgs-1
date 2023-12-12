From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Tue, 12 Dec 2023 14:30:14 +0000
Message-ID: <267247.rc1424076183@nixpkgs.nixlore.dev>
In-Reply-To: <267247.rc1423182729@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev> <267247.rc1423182729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1424076183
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

> this PR would still be a temporary (TM) way to

I wonder if we still misunderstood each other. To be clear, I hope that this PR's changes will stay and that we won't have to remove them. That cuda_compat would essentially work the same way as ROCm drivers do (which, afaiu, we link directly and which we don't need tools like nvidia-docker2 for). I only wonder about special cases where the user might just _hypothetically_ load a different libcuda
