From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 16:24:02 +0000
Message-ID: <276866.rc1453668344@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453668344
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

> If you pick a user name with User= and combine it with DynamicUser= and the user already exists statically it will be used for the service and the dynamic user logic is automatically disabled. This permits automatic up- and downgrades between static and dynamic UIDs. For example, it provides a nice way to move a system from static to dynamic UIDs in a compatible way: as long as you select the same User= value before and after switching DynamicUser= on, the service will continue to use the statically allocated user if it exists, and only operates in the dynamic mode if it does not.

https://0pointer.net/blog/dynamic-users-with-systemd.html

TIL, that `DynamicUser` downgrades to statically allocated users automatically.

Can we still always default to the "bupstash" username, if none is given? Otherwise the username will be derived from the unit name.
