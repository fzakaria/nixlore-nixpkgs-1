From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 17 Jan 2025 12:21:03 +0000
Message-ID: <370444.rc1920114523@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1920085193@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1920085193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1920114523
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +  };
> +  config = lib.mkIf cfg.enable {
> +    vars.settings.fileModule = file: {
> +      path =
> +        if file.config.secret then
> +          "${cfg.fileLocation}/secret/${file.config.generator}/${file.config.name}"
> +        else
> +          "${cfg.fileLocation}/public/${file.config.generator}/${file.config.name}";

no, because we don't read the value from them, they are just strings pointing to a path
