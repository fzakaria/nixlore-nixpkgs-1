From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux.kernel: parse and fetch next-MMMMYYYDD kernels
Date: Fri, 17 Nov 2023 07:26:08 +0000
Message-ID: <266027.rc1396797363@nixpkgs.nixlore.dev>
In-Reply-To: <266027.patch.794832935291@nixpkgs.nixlore.dev>
References: <266027@nixpkgs.nixlore.dev> <266027.patch.794832935291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266027#discussion_r1396797363
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/mainline.nix b/pkgs/os-specific/linux/kernel/mainline.nix
> @@ -6,8 +6,14 @@ let
> [...]
>    src =
> +    # -next kernels are a special case because they don't have tarballs on the CDN
> +    if lib.hasPrefix "next-" branch
> +      then fetchzip {
> +        url = "https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/snapshot/linux-next-${branch}.tar.gz";
> +        inherit (thisKernel) hash;
> +      }
>      # testing kernels are a special case because they don't have tarballs on the CDN

```suggestion
```
