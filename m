From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 18:11:43 +0000
Message-ID: <280482.rc1659925621@nixpkgs.nixlore.dev>
In-Reply-To: <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659925621
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -39,28 +50,37 @@ stdenv.mkDerivation rec {
> [...]
> +      zlib
> +      libpcap
> +      re2
> +    ]
> +    ++ lib.optionals withOpenCL [
> +      opencl-headers
> +      ocl-icd
> +    ];

This diff seems unnecessarily large, but the reindentation was forced by `nixfmt-rfc-style`. CC @infinisil @piegamesde
