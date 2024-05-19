From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Sun, 19 May 2024 16:25:44 +0000
Message-ID: <269460.rc1606063770@nixpkgs.nixlore.dev>
In-Reply-To: <269460.rc1545325623@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.rc1545325623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1606063770
X-GitHub-Login: SuperSandro2000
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

I find it still very annoying if programs force a unflexible umask if there is no strong reason for it.
