From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: use lld on pkgsStatic aarch64
Date: Fri, 05 Jan 2024 18:50:12 +0000
Message-ID: <278798.rc1443262711@nixpkgs.nixlore.dev>
In-Reply-To: <278798.patch.92dba4f41c20@nixpkgs.nixlore.dev>
References: <278798@nixpkgs.nixlore.dev> <278798.patch.92dba4f41c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278798#discussion_r1443262711
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -12,17 +12,25 @@ rec {
> [...]
> +
>      ccForBuild = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
>      cxxForBuild = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++";
> +    linkerForBuild = ccForBuild;
> +
>      ccForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
>      cxxForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
> +    linkerForHost = if isAarch64Static stdenv.targetPlatform then "${buildPackages.lld}/bin/ld.lld" else ccForHost;

We should check whether stdenv's linker is lld already, so we don't unnecessarily override it with a potentially different version.  Something like

```suggestion
    linkerForHost = if isAarch64Static stdenv.targetPlatform && !stdenv.cc.bintools.isLLVM then "${buildPackages.lld}/bin/ld.lld" else ccForHost;
```
