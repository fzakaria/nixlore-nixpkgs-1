From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: allow specifying secret settings
Date: Wed, 15 Oct 2025 10:39:18 +0000
Message-ID: <395551.rc2432073679@nixpkgs.nixlore.dev>
In-Reply-To: <395551.rc2432051218@nixpkgs.nixlore.dev>
References: <395551@nixpkgs.nixlore.dev> <395551.rc2432051218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395551#discussion_r2432073679
X-GitHub-Login: gepbird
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

This is a known issue: https://github.com/NixOS/nixpkgs/issues/409348

If you can reproduce it consistently with the current setup but not without this change, that would be a good step in solving it.
