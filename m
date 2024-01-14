From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sun, 14 Jan 2024 21:22:43 +0000
Message-ID: <276866.rc1451805488@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450710497@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450710497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1451805488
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

After some more research, it is tied to the call to `sqlite3_open_v2` inside rusqlite, so it might be hard to fix upstream
