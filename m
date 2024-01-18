From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: restart on failure
Date: Thu, 18 Jan 2024 09:53:45 +0000
Message-ID: <281654.rc1457195331@nixpkgs.nixlore.dev>
In-Reply-To: <281654.patch.5897d4eb0dae@nixpkgs.nixlore.dev>
References: <281654@nixpkgs.nixlore.dev> <281654.patch.5897d4eb0dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281654#discussion_r1457195331
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -230,7 +230,10 @@ in
>          description = "Self-contained authentication service";
>          wantedBy = [ "multi-user.target" ];
>          after = [ "network.target" ];
> -        serviceConfig.ExecStart = "${cfg.package.out}/bin/portunus-orchestrator";
> +        serviceConfig = {
> +          ExecStart = "${cfg.package.out}/bin/portunus-orchestrator";

Could you make a new commit for this change?
```suggestion
          ExecStart = "${cfg.package}/bin/portunus-orchestrator";
```
