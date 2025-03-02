From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: apply Qemu's vCPU limit
Date: Sun, 02 Mar 2025 11:44:59 +0000
Message-ID: <386224.rc1976607379@nixpkgs.nixlore.dev>
In-Reply-To: <386224.patch.64503c863335@nixpkgs.nixlore.dev>
References: <386224@nixpkgs.nixlore.dev> <386224.patch.64503c863335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386224#discussion_r1976607379
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -247,11 +247,17 @@ rec {
> [...]
>        if [ ''${NIX_BUILD_CORES:-0} = 0 ]; then
> -        QEMU_OPTS+=" -smp cpus=$(nproc)"
> +        QEMU_NR_VCPUS="$(nproc)"
>        else
> -        QEMU_OPTS+=" -smp cpus=$NIX_BUILD_CORES"
> +        QEMU_NR_VCPUS="$NIX_BUILD_CORES"
>        fi
> +      # qemu only supports 255 vCPUs (see error from `qemu -smp 256`)

`qemu` doesn't exist. Use `qemu-system-x86_64` instead?
