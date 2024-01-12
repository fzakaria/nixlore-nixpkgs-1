From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 17:01:48 +0000
Message-ID: <276866.rc1450710497@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1450710497
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,281 @@
> [...]
> +  };
> +
> +  config = mkMerge [
> +    (mkIf (cfg.jobs != {}) {
> +      systemd.tmpfiles.rules =
> +        mapAttrsToList
> +          (name: job: "d /var/lib/bupstash/send-logs/${name} 0700 ${job.user} ${job.group} - -")
> +          cfg.jobs;

Given that bupstash owns its working directory, can it not create that path itself? It really should, and if it does not, consider creating an upstream issue, so we can eventually remove this hack.

Are you worried about the permissions on that path? Either way, please set `StateDirectoryMode=0700` and consider `UMask = "0077"`.
