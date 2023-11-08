From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: patch cpp_extension.py for Jetson support
Date: Wed, 08 Nov 2023 00:23:17 +0000
Message-ID: <266081.rc1385790292@nixpkgs.nixlore.dev>
In-Reply-To: <266081.rc1385663400@nixpkgs.nixlore.dev>
References: <266081@nixpkgs.nixlore.dev> <266081.rc1385663400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266081#discussion_r1385790292
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -178,6 +181,10 @@ in buildPythonPackage rec {
>          'message(FATAL_ERROR "Found NCCL header version and library version' \
>          'message(WARNING "Found NCCL header version and library version'
>    ''
> +  # TODO(@connorbaker): Remove this patch after 2.1.0 lands.
> +  + lib.optionalString cudaSupport ''
> +    substituteInPlace torch/utils/cpp_extension.py --replace "'8.6', '8.9'" "'8.6', '8.7', '8.9'"

Fixed in latest -- I went with the latter instead of introducing a new patch file (mostly because I feel it sticks out visually and I don't want to have to generate a patch file).
