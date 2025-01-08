From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Wed, 08 Jan 2025 09:58:11 +0000
Message-ID: <361759.rc1906920461@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1905641174@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1905641174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1906920461
X-GitHub-Login: liberodark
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

Hi,

Can you explain more what option is a problem for you ? (For my understanding) 

- User = "root"; (Needed for correct right)
- Restart = "on-failure"; (You probably speak about this ? Why you want to remove ?)
- StateDirectory = "glpi-agent"; (Needed need for run correctly)
- WorkingDirectory = "/var/lib/glpi-agent"; (Needed for the folder)

Best Regards
