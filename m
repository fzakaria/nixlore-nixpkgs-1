From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 07 Aug 2025 03:35:04 +0000
Message-ID: <416148.rc2258861266@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2258861266
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +            ];
> +
> +            ExecStart = utils.escapeSystemdExecArgs [
> +              (lib.getExe pkgs.fosrl-gerbil)
> +              "--reachableAt=http://localhost:${toString cfg.gerbilPort}"
> +              "--generateAndSaveKeyTo=${toString cfg.dataDir}/config/key"
> +              "--remoteConfig=http://localhost:${toString finalSettings.server.internal_port}/api/v1/gerbil/get-config"
> +              "--reportBandwidthTo=http://localhost:${toString finalSettings.server.internal_port}/api/v1/gerbil/receive-bandwidth"

```suggestion
```
Deprecated in 1.1.0.
