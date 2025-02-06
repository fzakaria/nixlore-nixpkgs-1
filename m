From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 08:18:36 +0000
Message-ID: <372723.rc1944288383@nixpkgs.nixlore.dev>
In-Reply-To: <372723.patch.77ad0f574f6d@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.patch.77ad0f574f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944288383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/variant-lite/package.nix b/pkgs/by-name/va/variant-lite/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  cmakeFlags = [
> +    # https://github.com/martinmoene/variant-lite/issues/50
> +    "-DVARIANT_LITE_OPT_BUILD_TESTS=off"

```suggestion
    (lib.cmakeBool "VARIANT_LITE_OPT_BUILD_TESTS" false)
```
