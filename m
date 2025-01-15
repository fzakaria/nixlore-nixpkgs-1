From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ollama gpu acceleration
Date: Wed, 15 Jan 2025 17:27:35 +0000
Message-ID: <373924.rc1917072576@nixpkgs.nixlore.dev>
In-Reply-To: <373924.rc1915909569@nixpkgs.nixlore.dev>
References: <373924@nixpkgs.nixlore.dev> <373924.rc1915909569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373924#discussion_r1917072576
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
>        make ${dist_cmd} -j $NIX_BUILD_CORES
>      '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

> I'm not actually sure whether or not the CPU build does have any GPU libraries to copy, or whether my theory is at all accurate in the first place, so further testing is probably needed. See also my https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1897848350 on the topic.

There are multiple types of CPU runners that use the same structure. A rocm + CPU build ends up with:

```
lib/ollama/runners/:
cpu_avx  cpu_avx2  rocm_avx
```

Official ollama releases end up with `cpu_avx cpu_avx2 cuda_v11_avx cuda_v12_avx rocm_avx` folders under runners.
