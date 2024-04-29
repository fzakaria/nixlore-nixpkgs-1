From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Mon, 29 Apr 2024 15:01:14 +0000
Message-ID: <269460.rc1583236583@nixpkgs.nixlore.dev>
In-Reply-To: <269460.rc1545325623@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.rc1545325623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1583236583
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pghero.nix b/nixos/modules/services/misc/pghero.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +        WorkingDirectory = "${cfg.package}/share/pghero";
> +
> +        EnvironmentFile = cfg.environmentFiles;
> +        SupplementaryGroups = cfg.extraGroups;
> +
> +        DynamicUser = true;
> +        UMask = "0077";

Because PgHero does not (and shouldn’t) write any files for other programs to read.
