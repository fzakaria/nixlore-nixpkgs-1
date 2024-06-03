From: "yomaq" <yomaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Mon, 03 Jun 2024 13:59:08 +0000
Message-ID: <314798.rc1624511876@nixpkgs.nixlore.dev>
In-Reply-To: <314798.rc1624490859@nixpkgs.nixlore.dev>
References: <314798@nixpkgs.nixlore.dev> <314798.rc1624490859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314798#discussion_r1624511876
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -186,7 +196,10 @@ in
>            WorkingDirectory = cfg.dataDir;
>            User = cfg.user;
>            Group = cfg.group;
> -          EnvironmentFile = [ environmentFile ];
> +          EnvironmentFile = [
> +            environmentFile
> +            (lib.optional (cfg.settingsFile != null) cfg.settingsFile)
> +          ];

Module was working as it was, but it does return I list. I've fixed this now.
