From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Tue, 19 Mar 2024 17:32:30 +0000
Message-ID: <290495.rc1530810029@nixpkgs.nixlore.dev>
In-Reply-To: <290495.patch.0fceeb127701@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.patch.0fceeb127701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1530810029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +        WorkingDirectory = "/etc/pterodactyl";
> +        LimitNOFILE = 4096;
> +        PIDFile = "/run/wings/daemon.pid";
> +        RuntimeDirectory = "wings";
> +        RuntimeDirectoryMode = "0700";
> +        ExecStartPre = [
> +          "${pkgs.coreutils}/bin/cp ${cfgFile} \${RUNTIME_DIRECTORY}/wings.yaml"
> +          "${pkgs.bash}/bin/sh -c 'echo token: $(<${cfg.tokenFile}) >> \${RUNTIME_DIRECTORY}/wings.yaml'"

We would probably use yq as this could easily break the syntax.
