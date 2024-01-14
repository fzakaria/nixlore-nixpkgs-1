From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sun, 14 Jan 2024 22:36:25 +0000
Message-ID: <276866.rc1451816436@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450710497@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450710497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1451816436
X-GitHub-Login: Tom-Hubrecht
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

From the manpages, 
> The send log only remembers the data previously sent, so for efficient 'put' use, give each backup job a unique send log file.

We would need different `$HOME` for each pair of (`job`,`repository`)
