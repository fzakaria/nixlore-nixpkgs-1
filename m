From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Thu, 13 Feb 2025 12:14:59 +0000
Message-ID: <380046.rc1954390854@nixpkgs.nixlore.dev>
In-Reply-To: <380046.rc1947838805@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.rc1947838805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1954390854
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,71 @@
> [...]
> +  config = {
> +    systemd.services.routinator = {
> +      description = "Routinator 3000 is free, open-source RPKI Relying Party software made by NLnet Labs.";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      path = with pkgs; [ rsync ];
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} --config ${cfg.configFile} server";

lib.escapeSystemdExecArgs does not exist, you probably mean utils.escapeSystemdExecArgs?
