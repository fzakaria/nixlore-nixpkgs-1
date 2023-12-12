From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Tue, 12 Dec 2023 17:14:29 +0000
Message-ID: <267247.rc1424331123@nixpkgs.nixlore.dev>
In-Reply-To: <267247.rc1423182729@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev> <267247.rc1423182729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1424331123
X-GitHub-Login: yannham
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

> ust a thought: maybe we don't want the directly-linked cuda_compat to take precedence over the impure path. Rather, we want the impure path to also contain a cuda_compat. I.e. we want jetpack-nixos to deploy the compat libcuda, and we want the wrappers for ubuntu to also prefer the compat library over normal one

I interpreted this, at least on jetpack-nixos, as "let's put cuda_compat into /run/opengl-driver because it's more flexible: jetpack-nixos is now responsible for selecting cuda_compat or the normal drivers, and it's easy to dynamically change by toggling what we put in /run/opengl-driver without resorting to `LD_`". In the latter case, would this PR still be needed? It seems to me that the answer is _no_, but maybe I'm missing something
