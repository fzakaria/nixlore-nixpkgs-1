From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lomiri: OTA-4 update
Date: Thu, 01 Feb 2024 12:45:03 +0000
Message-ID: <284515.rc1474406235@nixpkgs.nixlore.dev>
In-Reply-To: <284515.patch.30cb7f983f87@nixpkgs.nixlore.dev>
References: <284515@nixpkgs.nixlore.dev> <284515.patch.30cb7f983f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284515#discussion_r1474406235
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
> @@ -96,8 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    "-DENABLE_MIRCLIENT=OFF"
> -    "-DENABLE_TESTS=${lib.boolToString finalAttrs.doCheck}"
> +    (lib.cmakeBool "ENABLE_MIRCLIENT" false)
> +    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.doCheck)

```suggestion
    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
```

Technically `mkDerivation` still overrides `doCheck`, so check final package attrs after the `mkDerivation` call instead of before
