From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Tue, 19 Mar 2024 13:24:37 +0000
Message-ID: <291305.rc1530361736@nixpkgs.nixlore.dev>
In-Reply-To: <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1530361736
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,90 @@
> [...]
> +    repo = "nvtop";
> +    rev = finalAttrs.version;
> +    hash = "sha256-MkkBY2PR6FZnmRMqv9MWqwPWRgixfkUQW5TWJtHEzwA=";
> +  };
> +
> +  cmakeFlags = with lib.strings; [
> +    "-DBUILD_TESTING=ON"
> +    "-DUSE_LIBUDEV_OVER_LIBSYSTEMD=ON"

```suggestion
    (cmakeBool "BUILD_TESTING" true)
    (cmakeBool "USE_LIBUDEV_OVER_LIBSYSYEMD" true)
```

I think we can use cmakeBool here too.
What do you think?
