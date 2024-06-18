From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 18 Jun 2024 04:18:45 +0000
Message-ID: <268378.rc1643742628@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1643719838@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1643719838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1643742628
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +, config
> +, gpuBackend ? (
> +  if config.cudaSupport
> +  then "cuda"
> +  else if config.rocmSupport
> +  then "rocm"
> +  else "none"
> +)

This may be vestigial, but I'm not sure.  I have older code doing things like using `torchWithCuda` if the `gpuBackend` is `"cuda"` for example.  I don't think that's right, because then you can't override your own `torch` (like via `torch-bin`).  This is a place where contributor documentation/advice could use some help.

In addition, I'm mostly blocked on `$TIME` and I can't even get this building presently because of `torch` via https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1643737084.
