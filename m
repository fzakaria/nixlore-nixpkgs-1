From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 17:08:13 +0000
Message-ID: <276866.rc1459364355@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459364355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +                '';
> +              };
> +
> +              user = mkOption {
> +                type = str;
> +                default = defaultClientUser;
> +                description = ''
> +                  User for the backup job. The default user '${defaultClientUser}' is not created, so it is only cosmetic.

```suggestion
                  User that executes the backup job. Will run as a [dynamic user](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=) by default.
                  If the backup needs to run under a static UID, declaring a user account with the same name is                   sufficient.
```

I don't think we need to put all the reasoning in there.
