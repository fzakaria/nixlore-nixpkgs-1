From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 18:02:09 +0000
Message-ID: <380731.rc2424715246@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.5dbf685defee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2424715246
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = baseNameOf cfg.dataDir;
> +        RuntimeDirectory = baseNameOf cfg.dataDir;
> +        ReadWritePaths = cfg.dataDir;
> +
> +        DynamicUser = true;

I am wondering if it would make sense to have this actually have a real system user. When running `beszel-hub superuser create ...`, the command just assumes that it's going to run as it is in `cwd`, and creates a new database right there. With a real user, the sysadmin could at least do `sudo -u beszel-hub beszel-hub --dir /var/lib/beszel-hub/beszel_data superuser create ...`

The alternative would be to put some sort of wrapper script in the environment that runs the commands as the service. There is a fancy new feature in systemd v258 `systemd-analyze unit-shell` that we might be able to use in a script that would run the commands with the environment of the unit. Using this tool would probably be quite experimental (for better or for worse). Both `nsenter` and `sudo -u` could be alternatives for the script, but I don't think they would work while the service is shut down. `nsenter` inherently so, and `sudo -u` because the user doesn't exist. 

(See also nextcloud) https://github.com/NixOS/nixpkgs/blob/52077cd26040bdd31a2872c5ec9b7262e25d0cb4/nixos/modules/services/web-apps/nextcloud.nix#L127-L190
