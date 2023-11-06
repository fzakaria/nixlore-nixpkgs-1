From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/unbound: fix wrong syscall filter and tighten sandbox
Date: Mon, 06 Nov 2023 17:33:16 +0000
Message-ID: <265733.rc1383713191@nixpkgs.nixlore.dev>
In-Reply-To: <265733.patch.bc422e2f617c@nixpkgs.nixlore.dev>
References: <265733@nixpkgs.nixlore.dev> <265733.patch.bc422e2f617c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265733#discussion_r1383713191
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -266,21 +265,20 @@ in {
> [...]
> -          "@cpu-emulation"
> -          "@debug"
> -          "@keyring"
> -          "@module"
> -          "mount"
> -          "@obsolete"
> -          "@resources"
> +          "~@clock @cpu-emulation @debug @keyring @module @mount @obsolete @resources @privileged"

What about starting with an allow-list `@system-service` which is recommended by systemd?  It may also simplify the above list.
