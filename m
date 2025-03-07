From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 07 Mar 2025 15:40:59 +0000
Message-ID: <380731.rc1985282982@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1985097588@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1985097588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1985282982
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,107 @@
> [...]
> +      after = [ "network-online.target" ];
> +
> +      environment = cfg.environment;
> +      path = lib.optionals (cfg.extraPath != null) cfg.extraPath;
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/beszel-agent

There is one package `beszel` which unifies the agent and hub binaries. I would also be a fan of packaging the binaries separately. AFAIK `getExe` shouldn't work here and for the hub service 🤔
