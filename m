From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:05:21 +0000
Message-ID: <276866.rc1455803032@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453722791@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453722791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455803032
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +                ${builtins.toString (mapAttrsToList (name: value: "${name}='${value}'") job.tags)} \
> +                :: ${if (job.command == null) then builtins.toString job.paths else job.command}
> +            '';
> +
> +            environment =
> +              {
> +                BUPSTASH_KEY = job.key;
> +                BUPSTASH_SEND_LOG = "/var/lib/bupstash/${name}.${repo}/sendlog";

Done
