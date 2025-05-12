From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Mon, 12 May 2025 02:39:40 +0000
Message-ID: <406307.rc2083728370@nixpkgs.nixlore.dev>
In-Reply-To: <406307.patch.8d49a2fb2196@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev> <406307.patch.8d49a2fb2196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#discussion_r2083728370
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -152,8 +160,16 @@ let
> [...]
>          (
>            while true; do
> -            availMemory=$(free -b | grep Mem | awk '{print $7}')
> -            freeSwap=$(free -b | grep Swap | awk '{print $4}')
> +            ${if stdenv.isDarwin then ''
> +              freeBlocks=$(vm_stat | grep free | awk '{ print $3 }' | sed 's/\.//')
> +              inactiveBlocks=$(vm_stat | grep inactive | awk '{ print $3 }' | sed 's/\.//')
> +              speculativeBlocks=$(vm_stat | grep speculative | awk '{ print $3 }' | sed 's/\.//')

Minor suggestion, we can do a single call to `vm_stat` and also do the grepping in awk:
```bash
output=$(vm_stat | sed 's/\.//g')
freeBlocks=$(awk '/free/ { print $3 }' <<<$output)
inactiveBlocks=$(awk '/inactive/ { print $3 }' <<<$output)
speculativeBlocks=$(awk '/speculative/ { print $3 }' <<<$output)
```
