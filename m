From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Sat, 07 Jun 2025 13:06:37 +0000
Message-ID: <389114.rc2133822310@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2133822310
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,309 @@
> [...]
> +        # ensure that the data directory is set up correctly
> +        mkdir -p ${cfg.dataDir}
> +        chmod 755 ${cfg.dataDir}
> +
> +        # substitute the settings file by environment variables
> +        # in this case read from EnvironmentFile
> +        test -f '${settingsFile}' && rm -f '${settingsFile}'
> +        old_umask=$(umask)

I think it would be a little easier to do this with a subshell, i.e.

```
(
  umask 0177
  ...
)
```

Then you don't have to care about restoring this.
