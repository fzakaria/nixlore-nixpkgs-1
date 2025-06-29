From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Sun, 29 Jun 2025 20:14:54 +0000
Message-ID: <398727.rc2173901624@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2173899196@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2173899196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2173901624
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

They’re leftover from the libc++abi patchset. I can drop this part.
