From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Wed, 18 Jun 2025 22:06:52 +0000
Message-ID: <398727.rc2155583564@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2115956251@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2115956251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2155583564
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -38,21 +38,5 @@ self: super: {
> [...]
> -        llvm-readtapi --filetype=tbd-v5 "$stub" \
> -        | jq '
> -          (.main_library, .libraries[]?).exported_symbols[]?.data.weak[]? |=
> -            select(startswith("__Z") | not)
> -        ' > $stub~
> -        llvm-readtapi --filetype=tbd-v4 $stub~ -o $stub
> -        rm $stub~
> -      done < <(find . -name '*.tbd' -print0)

I’ve updated the commit message to indicate why the workaround is being dropped.
