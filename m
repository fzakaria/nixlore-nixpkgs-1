From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Sun, 17 Nov 2024 14:10:45 +0000
Message-ID: <278704.rc1845473457@nixpkgs.nixlore.dev>
In-Reply-To: <278704.patch.b698aa94a3bd@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.patch.b698aa94a3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1845473457
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup/default.nix b/nixos/modules/services/web-apps/nextcloud-backup/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +      ${lib.getExe pkgs.bash} ${./backup.sh} "$@"
> +    '';
> +  };
> +  restoreScript = pkgs.writeShellApplication {
> +    name = "nextcloud-restore";
> +    runtimeInputs = runtimeInputs;
> +    text = ''
> +      ${setEnvVariables}

You can set the env using the `runtimeEnv` argument and then set the text to the `.sh` file directly.
