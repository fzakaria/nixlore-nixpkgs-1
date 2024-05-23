From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: fix typo in hydra init script
Date: Thu, 23 May 2024 18:04:57 +0000
Message-ID: <314038.rc1612116682@nixpkgs.nixlore.dev>
In-Reply-To: <314038.patch.c64e560c8627@nixpkgs.nixlore.dev>
References: <314038@nixpkgs.nixlore.dev> <314038.patch.c64e560c8627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314038#discussion_r1612116682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -335,7 +335,7 @@ in
>            mkdir -m 0700 -p ${baseDir}/queue-runner
>            mkdir -m 0750 -p ${baseDir}/build-logs
>            mkdir -m 0750 -p ${baseDir}/runcommand-logs
> -          chown hydra-queue-runner.hydra \
> +          chown hydra-queue-runner:hydra \

That is actually valid but triggers a warning

```
chown: warning: '.' should be ':': ‘hydra-queue-runner:hydra’
```
