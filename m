From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Mon, 12 May 2025 02:40:30 +0000
Message-ID: <406307.rc2083729024@nixpkgs.nixlore.dev>
In-Reply-To: <406307.patch.8d49a2fb2196@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev> <406307.patch.8d49a2fb2196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#discussion_r2083729024
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -152,8 +160,16 @@ let
> [...]
>            while true; do
> -            availMemory=$(free -b | grep Mem | awk '{print $7}')
> -            freeSwap=$(free -b | grep Swap | awk '{print $4}')
> +            ${if stdenv.isDarwin then ''
> +              freeBlocks=$(vm_stat | grep free | awk '{ print $3 }' | sed 's/\.//')
> +              inactiveBlocks=$(vm_stat | grep inactive | awk '{ print $3 }' | sed 's/\.//')
> +              speculativeBlocks=$(vm_stat | grep speculative | awk '{ print $3 }' | sed 's/\.//')
> +              availMemory=$((($freeBlocks+$inactiveBlocks+$speculativeBlocks)*$(pagesize)))

Minor nit, but math expressions can refer to variables directly, they don't need to be interpolated:

```bash
availMemory=$(( (freeBlocks+inactiveBlocks+speculativeBlocks) * $(pagesize) ))
```
