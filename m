From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Wed, 17 Jan 2024 12:23:15 +0000
Message-ID: <275730.rc1455426658@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1454232251@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1454232251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1455426658
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,79 @@
> [...]
> +    environment.etc."ctrld/ctrld.toml".source = settingsFormat.generate "ctrld.toml" cfg.settings;
> +
> +    systemd.services.ctrld = {
> +      description = "ctrld proxy client";
> +      startLimitIntervalSec = 5;
> +      startLimitBurst = 10;
> +      serviceConfig = {
> +        ExecStart = "${getExe pkgs.ctrld} start --config ${cfg.configFile}";

Done.
