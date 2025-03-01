From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 01 Mar 2025 01:42:16 +0000
Message-ID: <367695.rc1976209521@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1976209521
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
> @@ -37,38 +43,51 @@
> [...]
>        cmake
> +      # no ninja, it buffers console output and nix times out long periods of no output
>        rocm-cmake
>        clr
> +      git
> +      (writeShellScriptBin "amdclang++" ''
> +        exec clang++ "$@"
> +      '')

Should be able to drop this, clr has amdclang++ bin in PATH

```suggestion
```
