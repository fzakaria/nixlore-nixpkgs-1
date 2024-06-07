From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Fri, 07 Jun 2024 16:42:27 +0000
Message-ID: <311394.rc1631461162@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1627489448@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1627489448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1631461162
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -168,7 +168,7 @@ in
>  
>        apply = set: {
>          script = ''
> -          unset PATH
> +          export PATH=/empty

Done. The same is already done on line 38 in the same file, not sure why exactly.
