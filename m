From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 01:20:23 +0000
Message-ID: <276866.rc1454303518@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453668344@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453668344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1454303518
X-GitHub-Login: mweinelt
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

With a dynamic user it will only set the pretty name. In case a static user with that name exists, DynamicUser= will be disabled automatically. At least that is how I understand it.
