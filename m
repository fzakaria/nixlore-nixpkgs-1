From: "Damnjelly" <Damnjelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/filebrowser-quantum: init module
Date: Fri, 27 Jun 2025 08:00:11 +0000
Message-ID: <420300.rc2171122520@nixpkgs.nixlore.dev>
In-Reply-To: <420300.rc2170781972@nixpkgs.nixlore.dev>
References: <420300@nixpkgs.nixlore.dev> <420300.rc2170781972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420300#discussion_r2171122520
X-GitHub-Login: Damnjelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser-quantum.nix b/nixos/modules/services/web-apps/filebrowser-quantum.nix
> @@ -0,0 +1,363 @@
> [...]
> +
> +        EnvironmentFile = cfg.environmentFile;
> +
> +        ExecStart =
> +          let
> +            config =
> +              if (cfg.settings == { }) then
> +                "./config.yaml"

When no config.yaml is specified, filebrowser-quantum uses the config.yaml from the current working directory. Which in this case is the home directory since thats specified in the serviceConfig. But I agree it reads wierd like this. I changed it to read from the home directory explicitly and added a line about it to the description.
