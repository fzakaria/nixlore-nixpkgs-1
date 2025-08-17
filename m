From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add service config for hayabusa
Date: Sun, 17 Aug 2025 00:20:42 +0000
Message-ID: <381971.rc2280660325@nixpkgs.nixlore.dev>
In-Reply-To: <381971.rc2280653085@nixpkgs.nixlore.dev>
References: <381971@nixpkgs.nixlore.dev> <381971.rc2280653085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381971#discussion_r2280660325
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hayabusa.nix b/nixos/modules/services/misc/hayabusa.nix
> @@ -0,0 +1,50 @@
> [...]
> +        description = "the hayabusa daemon";
> +        after = [ "network.target" ];
> +        wants = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          Restart = "always";
> +          Type = "simple";
> +          ExecStart = "${cfg.package}/bin/hayabusa ${cfg.flags}";

Whhops, not removing the flag
```suggestion
          ExecStart = "${lib.getExe cfg.package} ${cfg.flags}";
```
