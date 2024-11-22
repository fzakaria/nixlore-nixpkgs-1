From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 10:56:54 +0000
Message-ID: <357830.rc1853732137@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852360924@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852360924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1853732137
X-GitHub-Login: xanderio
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

> Currently, you can't register users from the command line if the service is running as a DynamicUser. This is because the Omnom CLI tool runs as the user that starts it and it requires that all the files it needs are in its CWD.

In that case we should create a wrapper script that changes the user and set the CWD to the dataDir. See the `occ` wrapper in nextcloud module for example.


> Another use-case is if you want to run the service as a normal user in your system.

As this disables some security features that systemd provides when using `DynamicUser` I would personally recommend against it.
