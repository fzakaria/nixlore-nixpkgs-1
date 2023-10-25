From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: use separate runtime directories for each service
Date: Wed, 25 Oct 2023 18:44:11 +0000
Message-ID: <263315.rc1372181252@nixpkgs.nixlore.dev>
In-Reply-To: <263315.patch.413011ddf462@nixpkgs.nixlore.dev>
References: <263315@nixpkgs.nixlore.dev> <263315.patch.413011ddf462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263315#discussion_r1372181252
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -288,9 +289,9 @@ in
> [...]
>  
> -      environment = {
> -        KEA_PIDFILE_DIR = "/run/kea";
> -        KEA_LOCKFILE_DIR = "/run/kea";
> +      environment = rec {
> +        KEA_PIDFILE_DIR = "/run/${config.systemd.services.kea-ctrl-agent.serviceConfig.RuntimeDirectory}";
> +        KEA_LOCKFILE_DIR = KEA_PIDFILE_DIR;
>        };

I think making that recursive and concating things makes it less readable.

```suggestion
      environment = rec {
        KEA_PIDFILE_DIR = "/run/kea-ctrl-agent";
        KEA_LOCKFILE_DIR = "/run/kea-ctrl-agent";
      };
```
