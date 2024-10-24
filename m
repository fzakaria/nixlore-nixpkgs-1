From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 18:00:57 +0000
Message-ID: <350817.rc1815501647@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814556364@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814556364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815501647
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -33,18 +57,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # script doesn't allow the final linkage to happen with autotools
> +  cmakeFlags = lib.optionals isWindows [
> +    "-DLIBSWORD_LIBRARY_TYPE=Shared"
> +    "-DCROSS_COMPILE_MINGW32=TRUE"
> +    "-DICU_CONFIG_OPTS=\"--no-verify\""
>    ];
>  
> +  CXXFLAGS =

I suppose you could use it like: 

```nix
    lib.concatStringsSep " " [
      "-Wno-unused-but-set-variable"
      "-Wno-unknown-warning-option"
      # compat with icu61+ https://github.com/unicode-org/icu/blob/release-64-2/icu4c/readme.html#L554
      "-DU_USING_ICU_NAMESPACE=1"
    ];
```
