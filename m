From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:34:17 +0000
Message-ID: <367695.rc1981404138@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981404138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/amdsmi/default.nix b/pkgs/development/rocm-modules/6/amdsmi/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    # Manually unpack esmi_ib_src and add amd_hsmp.h so execute-process git clone doesn't run
> +    cp -rf --no-preserve=mode ${esmi_ib_src} ./esmi_ib_library
> +    mkdir -p ./esmi_ib_library/include/asm
> +    cp ./include/amd_smi/impl/amd_hsmp.h ./esmi_ib_library/include/asm/amd_hsmp.h
> +  '';
> +
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Fix ld.lld undefined reference: drmGetVersion
    (fetchpatch {
```
