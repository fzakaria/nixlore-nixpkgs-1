From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/unbound: fix wrong syscall filter and tighten sandbox
Date: Mon, 06 Nov 2023 20:26:52 +0000
Message-ID: <265733.rc1383943236@nixpkgs.nixlore.dev>
In-Reply-To: <265733.rc1383713191@nixpkgs.nixlore.dev>
References: <265733@nixpkgs.nixlore.dev> <265733.rc1383713191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265733#discussion_r1383943236
X-GitHub-Login: nbdd0121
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

Good point. I have tested that just `@system-service` is sufficient (usage of two privileges doesn't involve special syscall)
