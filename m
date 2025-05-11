From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.05] xen: 4.19.1 -> 4.19.2
Date: Sun, 11 May 2025 02:57:37 +0000
Message-ID: <406036.rc2083382811@nixpkgs.nixlore.dev>
In-Reply-To: <406036.rc2083377112@nixpkgs.nixlore.dev>
References: <406036@nixpkgs.nixlore.dev> <406036.rc2083377112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406036#discussion_r2083382811
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-boot-builder.sh b/nixos/modules/virtualisation/xen-boot-builder.sh
> @@ -89,7 +89,8 @@ EOF
>          # https://xenbits.xenproject.org/docs/unstable/misc/efi.html.
>          [ "$1" = "debug" ] && echo -e "\e[1;34mxenBootBuilder:\e[0m making Xen UKI..."
>          xenEfi=$(jq -re '."org.xenproject.bootspec.v1".xen' "$bootspecFile")
> -        padding=$(objdump --header --section=".pad" "$xenEfi" | awk '/\.pad/ { printf("0x%016x\n", strtonum("0x"$3) + strtonum("0x"$4))};')
> +        finalSection=$(objdump --header "$xenEfi" | tail -n 2 | head -n 1 | grep -Eo '\.[a-z]*')

Doesn't look like --numeric-sort supports hex, I think we should just use default (lexicographical) ordering

```
❯ echo "00000000001e1000
  00000000001d5e28
  000000000017f000
  00000000000002d0" | sort --numeric-sort
00000000001d5e28
00000000001e1000
00000000000002d0
000000000017f000
```
