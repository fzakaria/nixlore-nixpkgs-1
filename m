From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 07 Mar 2025 16:46:21 +0000
Message-ID: <380731.rc1985383326@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1985383326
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
> +      path = cfg.extraPath;
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${lib.getExe cfg.package}/bin/beszel-agent

```suggestion
          ${cfg.package}/bin/beszel-agent
```
This won't work, since the the `beszel` package has no `mainProgram` attribute. The same goes for the `hub` config. If the beszel ever gets split into an agent and hub package, then you could use `lib.getExe`.
