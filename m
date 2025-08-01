From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Fri, 01 Aug 2025 13:20:36 +0000
Message-ID: <398727.rc2247978670@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2173899508@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2173899508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2247978670
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libcxx/default.nix b/pkgs/os-specific/darwin/libcxx/default.nix
> @@ -0,0 +1,26 @@
> +{
> +  apple-sdk,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "libcxx";
> +  inherit (apple-sdk) src version;

What I’m doing in Swift is appending the version as a build identifier, so it would be `libcxx-19.1.2+apple-sdk-15.5` for the 15.5 SDK. The libc++ version is defined as `_LIBCPP_VERSION` in `$dev/include/c++/v1/__config`.
