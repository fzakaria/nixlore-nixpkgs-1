From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dpdk: 24.07 -> 25.03
Date: Tue, 29 Apr 2025 19:49:22 +0000
Message-ID: <402786.rc2067255397@nixpkgs.nixlore.dev>
In-Reply-To: <402786.patch.97c362cbfb00@nixpkgs.nixlore.dev>
References: <402786@nixpkgs.nixlore.dev> <402786.patch.97c362cbfb00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402786#discussion_r2067255397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spdk/package.nix b/pkgs/by-name/sp/spdk/package.nix
> @@ -69,6 +69,10 @@ stdenv.mkDerivation rec {
> 
>    postPatch = ''
>      patchShebangs .
> +
> +    # can be removed again with next release, check is already in master
> +    substituteInPlace module/scheduler/dpdk_governor/dpdk_governor.c \
> +      --replace "<rte_power.h>" " <rte_power_cpufreq.h>"

```suggestion
      --replace-fail "<rte_power.h>" " <rte_power_cpufreq.h>"
```
