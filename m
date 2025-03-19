From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd: add nixos module
Date: Wed, 19 Mar 2025 16:50:16 +0000
Message-ID: <391184.rc2003815876@nixpkgs.nixlore.dev>
In-Reply-To: <391184.patch.d625ccd0cdb1@nixpkgs.nixlore.dev>
References: <391184@nixpkgs.nixlore.dev> <391184.patch.d625ccd0cdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391184#discussion_r2003815876
X-GitHub-Login: toastal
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

Does this need to be root? Can a systemd user or whatever not be used?
