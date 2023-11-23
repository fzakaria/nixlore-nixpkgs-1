From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 21:28:16 +0000
Message-ID: <268378.rc1403737291@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1401276274@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1401276274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1403737291
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/custom-nodes.nix b/pkgs/by-name/co/comfyui/custom-nodes.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "ssitu";
> +      repo = "ComfyUI_UltimateSDUpscale";
> +      rev = "6ea48202a76ccf5904ddfa85f826efa80dd50520";
> +      hash = "sha256-fUZ0AO+LARa+x30Iu+8jvEDun4T3f9G0DOlB2XNxY9Q=";
> +      fetchSubmodules = true;
> +    };

I think I misread the code here on my first review pass.
This is probably fine as it is, and we can safely ignore my comment here.
May want to consider patching shebangs with ``patchShebangs`` on the output however.
Just if you see anything particularly bad like ``#!/bin/bash``, ``#!/bin/python3``, etc.
