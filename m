From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reposilite: init module
Date: Sat, 21 Sep 2024 23:28:48 +0000
Message-ID: <340558.rc1769672191@nixpkgs.nixlore.dev>
In-Reply-To: <340558.patch.6460e720edfe@nixpkgs.nixlore.dev>
References: <340558@nixpkgs.nixlore.dev> <340558.patch.6460e720edfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340558#discussion_r1769672191
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,253 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart =
> +          let
> +            config-cdn = settingsFormat.generate "reposilite.cdn" cfg.settings;
> +            tokens = lib.concatStringsSep " " (map (t: "--token ${t}") cfg.tokens);
> +          in
> +          "${getExe cfg.package} --local-configuration ${config-cdn} --local-configuration-mode none --working-directory /var/lib/reposilite ${tokens}";

I'm not familiar with this service, but are there any better ways to provide the tokens to the program than `--token`? Cli args are available to all users on a system via `/proc/<pid>/cmdline`. Environment vars or files would be much more preferrable
