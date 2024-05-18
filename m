From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: replace propagated ps input with abspath patch
Date: Sat, 18 May 2024 22:14:55 +0000
Message-ID: <311763.rc1605904210@nixpkgs.nixlore.dev>
In-Reply-To: <311763.patch.057c0f0b9df7@nixpkgs.nixlore.dev>
References: <311763@nixpkgs.nixlore.dev> <311763.patch.057c0f0b9df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311763#discussion_r1605904210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -66,7 +67,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # On Darwin, always set CMAKE_SHARED_LIBRARY_RUNTIME_C_FLAG.
> -  ++ lib.optional stdenv.isDarwin ./006-darwin-always-set-runtime-c-flag.diff;
> +  ++ lib.optional stdenv.isDarwin ./006-darwin-always-set-runtime-c-flag.diff
> +  # On platforms where ps is not part of stdenv, patch the invocation of ps to use an absolute path.
> +  ++ lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) (
> +    substituteAll {
> +      src = ./007-darwin-bsd-ps-abspath.diff;
> +      ps = "${lib.getBin ps}/bin/ps";

```suggestion
      ps = lib.getExe ps;
```
