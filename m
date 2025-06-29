From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Sun, 29 Jun 2025 20:35:19 +0000
Message-ID: <398727.rc2173907588@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2173899508@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2173899508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2173907588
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

I don’t know what to put. There’s enough misunderstanding around what version of Clang is shipped by Apple that people might reflexively go with the LLVM one because it is slightly newer, or they might be confused when 14.x has an actually older runtime (or 26.0 has a newer one).

Are there any examples of conditioning on libc++ version?
