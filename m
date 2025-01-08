From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Wed, 08 Jan 2025 10:06:48 +0000
Message-ID: <361759.rc1906932704@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1905641174@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1905641174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1906932704
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,61 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} --conf-file ${configFile} --vardir /var/lib/glpi-agent --daemon --no-fork";
> +        User = "root";
> +        Restart = "on-failure";
> +        StateDirectory = "glpi-agent";
> +        WorkingDirectory = "/var/lib/glpi-agent";

`User=root` is the default and can be removed. `WorkingDirectory` is not what creates the directory, it simply sets the process' working directory, which is probably unnecessary.
