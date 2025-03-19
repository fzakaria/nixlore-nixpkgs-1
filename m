From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd: add nixos module
Date: Wed, 19 Mar 2025 17:03:00 +0000
Message-ID: <391184.rc2003840318@nixpkgs.nixlore.dev>
In-Reply-To: <391184.rc2003815876@nixpkgs.nixlore.dev>
References: <391184@nixpkgs.nixlore.dev> <391184.rc2003815876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391184#discussion_r2003840318
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ynetd.nix b/nixos/modules/services/misc/ynetd.nix
> @@ -0,0 +1,103 @@
> [...]
> +          -a ${instanceCfg.bindAddress} \
> +          -p ${toString instanceCfg.port} \
> +          -u ${instanceCfg.user} \
> +          ${optionalString (instanceCfg.workingDir != "") "-d ${instanceCfg.workingDir}"} \
> +          ${instanceCfg.extraFlags} \
> +          "${instanceCfg.command}"
> +      '';
> +      User = "root";

This is the bit I feel a little uneasy regarding, I have a little explanation in the second paragraph of my PR, like we could set it to a less powerful user, but then for cgroups I believe it would need `CAP_SYS_ADMIN` at which point it's basically root just under another name.
