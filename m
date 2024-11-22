From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 14:22:53 +0000
Message-ID: <357830.rc1853991680@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852360924@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852360924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1853991680
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +            rsync -a --chmod=u=rwX,go=rX "${cfg.package}/share/$dir" "${cfg.dataDir}/"
> +          fi
> +        done
> +      '';
> +    };
> +
> +    # If the service user is not dynamic, a normal group must exist
> +    users.groups = lib.mkIf ((!isDynamicUser) && (cfg.group == "omnom")) { omnom = { }; };

> In that case we should create a wrapper script that changes the user and set the CWD to the dataDir. See the occ wrapper in nextcloud module for example.

This is a great idea, but even with this, I wasn't able to create users from the command line as a `DynamicUser`, as it can't cd there (which I even tried to do with `systemd-run`).

I think that it'd probably be better to run the service non-dynamically for now until the program doesn't need to run from the CWD anymore. What do you think?
