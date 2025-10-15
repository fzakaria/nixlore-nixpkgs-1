From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: allow specifying secret settings
Date: Wed, 15 Oct 2025 10:33:28 +0000
Message-ID: <395551.rc2432051218@nixpkgs.nixlore.dev>
In-Reply-To: <395551.patch.27d160b60bb2@nixpkgs.nixlore.dev>
References: <395551@nixpkgs.nixlore.dev> <395551.patch.27d160b60bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395551#discussion_r2432051218
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -102,13 +123,41 @@ in
> [...]
> +            '';
> +            secretReplacements = concatMapStrings mkSecretReplacement secretPaths;
>            in
> -          "${getExe cfg.package} --config ${glance-yaml}";
> +          # Use "+" to run as root because the secrets may not be accessible to glance
> +          "+"
> +          + pkgs.writeShellScript "glance-start-pre" ''
> +            install -m 600 -o $USER ${settingsFile} ${mergedSettingsFile}

This has some kind of race issue:
```
жов 15 13:25:26 akane systemd[1]: Starting Glance feed dashboard server...
жов 15 13:25:26 akane q50pd6wppmbs9289l45c3zaswjv4669y-glance-start-pre[894]: install: invalid user 'glance'
жов 15 13:25:26 akane systemd[1]: glance.service: Control process exited, code=exited, status=1/FAILURE
жов 15 13:25:26 akane systemd[1]: glance.service: Failed with result 'exit-code'.
жов 15 13:25:26 akane systemd[1]: Failed to start Glance feed dashboard server.
```
