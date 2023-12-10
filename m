From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_compat: automatically discover libnvrm* on jetsons
Date: Sun, 10 Dec 2023 18:02:55 +0000
Message-ID: <273389.rc1421792483@nixpkgs.nixlore.dev>
In-Reply-To: <273389.patch.887357701e4c@nixpkgs.nixlore.dev>
References: <273389@nixpkgs.nixlore.dev> <273389.patch.887357701e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273389#discussion_r1421792483
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -43,9 +47,42 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
> [...]
> +        "libnvrm_sync.so"
> +        "libnvos.so"
> +        "libnvsciipc.so"
> +        "libnvsocsys.so"
> +        "libnvrm_chip.so"
> +        "libnvrm_host1x.so"
> +        "libstdc++.so"
> +      ];

Quoting the message from matrix:

> I'm wondering if we could somehow move this to nixglhost (e.g. as LD_PRELOAD) or maybe we could write and link a library that would scan /usr/lib/aarch-blahblaah/tegra and dlopen stuff in the correct order.

...presumably, this list might change at any time, i.e. our current nixpkgs revision might not be compatible with the future jetpacks
