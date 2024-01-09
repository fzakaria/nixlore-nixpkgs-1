From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 21:59:24 +0000
Message-ID: <277898.rc1446660537@nixpkgs.nixlore.dev>
In-Reply-To: <277898.rc1446647383@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.rc1446647383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446660537
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -3,153 +3,189 @@
> [...]
> +      # Note this is only a problem for stage1.
> +      script = ''
> +        ln -s /run /var/run || true
> +
> +        ${cfg.package}/bin/acpid \
> +          --foreground \
> +          --netlink \
> +          --confdir "${acpiConfFor cfg}/handlers" \

No, it behaves similarly to running it interactively
```sh
> echo hi \
>  \
>  \
>  \
>
hi
>
```
