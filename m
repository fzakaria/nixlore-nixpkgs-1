From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Fri, 19 Jul 2024 12:22:22 +0000
Message-ID: <328422.rc1684299419@nixpkgs.nixlore.dev>
In-Reply-To: <328422.patch.d95b9673ca7e@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.patch.d95b9673ca7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1684299419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeve/package.nix b/pkgs/by-name/xe/xeve/package.nix
> @@ -17,18 +17,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  cmakeFlags = let inherit (lib) cmakeBool cmakeFeature optional;
> +                   inherit (stdenv.hostPlatform) isAarch64 isDarwin;
> +                in optional isAarch64 (cmakeBool "ARM" true)
> +                ++ optional isDarwin
> +                            (cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");

```suggestion
  cmakeFlags = lib.optional stdenv.hostPlatform.isAarch64 (lib.cmakeBool "ARM" true)
    ++ lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");
```
less and boring code is always better :)
