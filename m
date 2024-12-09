From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.10.9 -> 0.10.10
Date: Mon, 09 Dec 2024 17:03:54 +0000
Message-ID: <361641.rc1876359502@nixpkgs.nixlore.dev>
In-Reply-To: <361641.patch.a012e681284f@nixpkgs.nixlore.dev>
References: <361641@nixpkgs.nixlore.dev> <361641.patch.a012e681284f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361641#discussion_r1876359502
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -58,18 +56,7 @@ buildGoModule rec {
> [...]
> -          kclvm
> -          kclvm_cli
> -        ]
> -      }" \
> -      --prefix KCL_LIB_HOME : "${lib.makeLibraryPath [ kclvm ]}" \
> -      --prefix KCL_GO_DISABLE_INSTALL_ARTIFACT : false
> -  '';
> +  doCheck = !(with stdenv; isDarwin && isAarch64); # turning off tests in this case as ofBorg does not ternimate waiting for a builder

```suggestion
  doCheck = !(with stdenv; isDarwin && isAarch64); # turning off tests in this case as ofBorg does not terminate waiting for a builder
```
*typo
