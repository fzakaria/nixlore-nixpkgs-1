From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: support non-core btf mode
Date: Sun, 22 Jun 2025 02:32:13 +0000
Message-ID: <418733.rc2160203723@nixpkgs.nixlore.dev>
In-Reply-To: <418733.rc2160202912@nixpkgs.nixlore.dev>
References: <418733@nixpkgs.nixlore.dev> <418733.rc2160202912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418733#discussion_r2160203723
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -94,16 +97,23 @@ buildGoModule rec {
> [...]
> +      substituteInPlace Makefile \
> +        --replace-fail '/bin/bash' '${lib.getExe bash}'
> +    ''
> +    + lib.optionalString withNonBTF ''
> +      substituteInPlace variables.mk \
> +        --replace-fail "-emit-llvm" "-emit-llvm -I${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/include -Wno-error=implicit-function-declaration"
> +      KERN_BUILD_PATH=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build KERN_SRC_PATH=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source make ebpf_noncore
> +    ''

Well it is combined by go-bindata before compiling. It is difficult to move it into another package.
