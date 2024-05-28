From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Tue, 28 May 2024 23:46:18 +0000
Message-ID: <269460.rc1617999757@nixpkgs.nixlore.dev>
In-Reply-To: <269460.rc1545325806@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.rc1545325806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1617999757
X-GitHub-Login: tie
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

> At the point postgres starts, the user/group for pghero don't exist yet and I am not sure how postgres handles that.

Same as if PgHero is deployed after PostgreSQL? I’m not really sure what is the issue you are trying to highlight here.

At work, we are using exactly this configuration for production servers (DynamicUser that connects via local peer/ident authentication). NixOS test also covers this case (I’ve added the comment to document that).
