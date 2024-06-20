From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce 10.13 xnu
Date: Thu, 20 Jun 2024 21:32:01 +0000
Message-ID: <273016.rc1648165778@nixpkgs.nixlore.dev>
In-Reply-To: <273016.rc1644809990@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev> <273016.rc1644809990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016#discussion_r1648165778
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    substituteInPlace makedefs/MakeInc.def \
> +      --replace-fail "-c -S -m" "-c -m"
> +
> +    substituteInPlace makedefs/MakeInc.top \
> +      --replace-fail "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
> +
> +    substituteInPlace libsyscall/xcodescripts/mach_install_mig.sh \

ah-- i just looked at the source and see that

```sh
if [[ ( "$MACHINE_ARCH" =~ ^"arm64" ) ]]
then
    # MACHINE_ARCH *really* needs to be a 32-bit arch to generate vm_map_internal.h correctly, even if there are no 32-bit targets.
    MACHINE_ARCH="armv7"
fi
```
still exists -- i think that will create issues with cc-wrapper as it adds aarch64 specific flags which makes clang fail. i don't think the x64 build adds cpu specific flags so x64 works fine.
