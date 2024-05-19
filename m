From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Sun, 19 May 2024 16:39:03 +0000
Message-ID: <269460.rc1606065791@nixpkgs.nixlore.dev>
In-Reply-To: <269460.rc1545325806@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.rc1545325806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1606065791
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

Yes but that can be really tricky to use with such authentication types. At the point postgres starts, the user/group for pghero don't exist yet and I am not sure how postgres handles that. From my experience with other services doing socket auth, that does not always works great.
