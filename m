From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Sat, 07 Jun 2025 13:09:27 +0000
Message-ID: <389114.rc2133823106@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2133823106
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,309 @@
> [...]
> +      preStart = ''
> +        # ensure that the data directory is set up correctly
> +        mkdir -p ${cfg.dataDir}
> +        chmod 755 ${cfg.dataDir}
> +
> +        # substitute the settings file by environment variables
> +        # in this case read from EnvironmentFile
> +        test -f '${settingsFile}' && rm -f '${settingsFile}'

Unless I"m missing something, this is entirely superfluous: envsubst replaces the file already.
