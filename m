From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Mon, 10 Jun 2024 22:57:09 +0000
Message-ID: <269460.rc1633930080@nixpkgs.nixlore.dev>
In-Reply-To: <269460.rc1545325806@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.rc1545325806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1633930080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pghero.nix b/nixos/modules/services/misc/pghero.nix
> @@ -0,0 +1,138 @@
> [...]
> +        Restart = "always";
> +
> +        WorkingDirectory = "${cfg.package}/share/pghero";
> +
> +        EnvironmentFile = cfg.environmentFiles;
> +        SupplementaryGroups = cfg.extraGroups;
> +
> +        DynamicUser = true;

> Same as if PgHero is deployed after PostgreSQL?

It depends on the start ordering of the services and how postgres handles users. If you say it works, then I take your word for that.
