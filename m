From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Tue, 20 May 2025 21:47:29 +0000
Message-ID: <408555.rc2098926923@nixpkgs.nixlore.dev>
In-Reply-To: <408555.rc2098571213@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev> <408555.rc2098571213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#discussion_r2098926923
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +assert torch.cudaSupport;
> +
> +let
> +  pname = "flashinfer";
> +  version = "0.2.5";
> +
> +  inherit (torch) cudaPackages;

Sounds good. Just to confess that I did it this way because

1. I saw other packages doing this (not an execuse though)
2. I already had `torch` built locally and I think in this way I can safely avoid triggering the rebuild of the CUDA family packages, which usually takes a lot of time. I find it strange that sometimes CUDA packages gets rebuild even if I think it shouldn't ...
