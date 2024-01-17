From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 00:28:18 +0000
Message-ID: <276866.rc1454253418@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453668344@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453668344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1454253418
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +            serviceConfig = {
> +              Type = "oneshot";
> +              RuntimeDirectory = "bupstash/${name}.${repo}";
> +              StateDirectory = "bupstash/${name}.${repo}";
> +              WorkingDirectory = "/var/lib/bupstash/${name}.${repo}";
> +              DynamicUser = true;
> +              User = mkIf (job.user != null) job.user;
> +              Group = mkIf (job.group != null) job.group;

Can't this create problems when no `bupstash` user really exists and then we have different users with the same same and different uids
