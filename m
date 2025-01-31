From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-dawn: init at chromium/6988
Date: Fri, 31 Jan 2025 14:04:28 +0000
Message-ID: <378114.rc1937371528@nixpkgs.nixlore.dev>
In-Reply-To: <378114.patch.c9e6e65a2139@nixpkgs.nixlore.dev>
References: <378114@nixpkgs.nixlore.dev> <378114.patch.c9e6e65a2139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378114#discussion_r1937371528
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-dawn/package.nix b/pkgs/by-name/go/google-dawn/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +          ${listOfSubmodules}
> +        ''
> +      )
> +    + ''
> +      # Empty ABSL_RANDOM_HWAES_X64_FLAGS for arm
> +      chmod -R +w $NIX_BUILD_TOP
> +      sed -i -e 's/-msse4.1//g' -e 's/-maes//g' $NIX_BUILD_TOP/third_party/abseil-cpp/absl/copts/GENERATED_AbseilCopts.cmake
> +    '';

```suggestion
      sed -i -e 's/-msse4.1//g' -e 's/-maes//g' $NIX_BUILD_TOP/third_party/abseil-cpp/absl/copts/GENERATED_AbseilCopts.cmake
      runHook postUnpack
    '';
```
