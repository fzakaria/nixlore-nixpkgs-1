From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Fri, 09 May 2025 02:52:17 +0000
Message-ID: <404871.rc2080818371@nixpkgs.nixlore.dev>
In-Reply-To: <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev> <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#discussion_r2080818371
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,324 @@
> [...]
> +        if [ ! -f '${registrationFile}' ]; then
> +          ${lib.getExe pkgs.mautrix-discord} \
> +            --generate-registration \
> +            --config='${settingsFile}' \
> +            --registration='${registrationFile}'
> +        fi
> +
> +        chmod 640 ${registrationFile}

I only got this to work for myself when I changed this to 644.

```suggestion
        chmod 644 ${registrationFile}
```
