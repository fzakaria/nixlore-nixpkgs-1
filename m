From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Tue, 25 Mar 2025 23:56:07 +0000
Message-ID: <377785.rc2013085325@nixpkgs.nixlore.dev>
In-Reply-To: <377785.patch.93d1e2517b8b@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev> <377785.patch.93d1e2517b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#discussion_r2013085325
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -47,20 +47,19 @@ buildPythonPackage {
> [...]
> +  # ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +  #   # This should match the SDK used by `torch` above
> +  #   apple-sdk_13
> +  #
> +  #   # error: unknown type name 'MPSGraphCompilationDescriptor'; did you mean 'MPSGraphExecutionDescriptor'?
> +  #   # https://developer.apple.com/documentation/metalperformanceshadersgraph/mpsgraphcompilationdescriptor/
> +  #   (darwinMinVersionHook "12.0")
> +  # ];

@GaetanLepage Why is this block commented out? Is this not needed anymore and should be removed? Or is this just forgotten WIP change which should not be committed?
