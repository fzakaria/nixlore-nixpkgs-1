From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Sat, 08 Feb 2025 14:52:00 +0000
Message-ID: <380046.rc1947838805@nixpkgs.nixlore.dev>
In-Reply-To: <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1947838805
X-GitHub-Login: mweinelt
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

It is preferable to build commands as a list to ensure the correct tokenization and leave concatenation and escaping to a helper function.

Also, a great opportunity to enable an escape hatch for passing additional command line flags, think for example `--verbose`.

```suggestion
        ExecStart = utils.escapeSystemdExecArgs ([
        	(lib.getExe cfg.package)
        	"--config=${cfg.configFile}"
       ] ++ cfg.extraArgs ++ [
        	"server"
        ])
```
