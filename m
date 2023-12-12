From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Tue, 12 Dec 2023 10:55:00 +0000
Message-ID: <267247.rc1423822721@nixpkgs.nixlore.dev>
In-Reply-To: <267247.rc1423182729@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev> <267247.rc1423182729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1423822721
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

All in all, I think I agree with you. The driver is provided impurely in `/run/opengl-driver`, and as `cuda_compat` is supposed be a drop-in replacement for the driver, I don't see a good reason why it should be treated differently.

That being said, I think right now jetpack-nixos is lagging behind (based on NixOS 22.11), so this PR would still be a temporary (TM) way to get cuda_compat working there without waiting for a newer jetpack? But, I would be tempted to get rid of this once #256324 and associated PRs all make it into a NixOS release, and jetpack-nixos supports that release.
