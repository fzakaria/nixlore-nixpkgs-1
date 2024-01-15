From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Mon, 15 Jan 2024 09:58:38 +0000
Message-ID: <276866.rc1452156099@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450664254@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450664254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1452156099
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,294 @@
> [...]
> +
> +                serviceConfig = {
> +                  Type = "oneshot";
> +                  RuntimeDirectory = "bupstash";
> +                  StateDirectory = "bupstash";
> +                  WorkingDirectory = "/var/lib/bupstash";
> +                  User = job.user;
> +                  Group = job.group;

I added `CAP_DAC_READ_SEARCH` to the capabilities, so that the service is able to read all files, but not modify them, optionally, a user and group can be specified
