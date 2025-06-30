From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Mon, 30 Jun 2025 04:25:08 +0000
Message-ID: <398727.rc2174189310@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2173899196@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2173899196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2174189310
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libcxx/default.nix b/pkgs/os-specific/darwin/libcxx/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cp -rv usr/include/c++ "$out/include"
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    abiNamespace = "__1";
> +    isLLVM = true;
> +  };

The `abiNamespace` was unused, but `isLLVM` is used by `cc-wrapper` to determine if the C++ library is from LLVM or not. Dropping it breaks the wrapper, so I only dropped the ABI namespace.
