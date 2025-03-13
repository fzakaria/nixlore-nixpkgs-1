From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Thu, 13 Mar 2025 22:23:31 +0000
Message-ID: <380731.rc1994375509@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1994375509
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,89 @@
> [...]
> +        '';
> +
> +        EnvironmentFile = cfg.environmentFile;
> +
> +        DynamicUser = true;
> +        LockPersonality = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;

```nix
PrivateDevices = true;
```
This causes some problems with running `nvidia-smi` with the service. I always get, that nvidia-smi can't find GPUs on the system. I guess it can be set to false? Or set it to false, if the GPU environmental variable is turned on!
