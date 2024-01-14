From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sun, 14 Jan 2024 21:31:42 +0000
Message-ID: <276866.rc1451806676@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450710497@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450710497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1451806676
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

Just setting `environment.HOME = "/var/lib/bupstash"` should solve this.

> --send-log PATH
>
>    Path to the send log file, defaults to one of the following, in order, provided the appropriate environment variables are set, $BUPSTASH_SEND_LOG, $XDG_CACHE_HOME/.cache/bupstash/bupstash.sendlog or $HOME/.cache/bupstash/bupstash.sendlog.

https://bupstash.io/doc/man/bupstash-put.html
