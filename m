From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scion: improve robustness
Date: Wed, 03 Jul 2024 05:50:34 +0000
Message-ID: <324059.rc1663529570@nixpkgs.nixlore.dev>
In-Reply-To: <324059.patch.cf2b2f89c479@nixpkgs.nixlore.dev>
References: <324059@nixpkgs.nixlore.dev> <324059.patch.cf2b2f89c479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324059#discussion_r1663529570
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
> @@ -156,17 +156,51 @@ in
> [...]
> +    succeed("${pingAll} >&2")
> +
> +    # Reboot machines, wait for service, and ping again
> +    reboot()
> +    wait_for_unit("scion-control.service")
> +    succeed("${pingAll} >&2")
> +
> +    # Crash, start, wait for service, and ping again

I like the idea of simulating this, very cool
