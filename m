From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 14:58:31 +0000
Message-ID: <276866.rc1453551123@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450710497@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450710497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453551123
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

Bupstash should really take the repository into account when creating send logs. I think we should file an upstream issue for this.
