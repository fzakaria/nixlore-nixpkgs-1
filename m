From: "azmeuk" <azmeuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 15 Aug 2024 17:22:01 +0000
Message-ID: <333225.rc1718747100@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1718668725@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1718668725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1718747100
X-GitHub-Login: azmeuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
> @@ -0,0 +1,391 @@
> [...]
> +    # This is not a migration, just an initial setup of schemas
> +    systemd.services.canaille-install = {
> +      # We want this on boot, not on socket activation
> +      wantedBy = [ "multi-user.target" ];
> +      after = optional createLocalPostgresqlDb "postgresql.service";
> +      serviceConfig = commonServiceConfig // {
> +        Type = "oneshot";
> +        ExecStart = "${getExe finalPackage} install";

This should be safe to do. `install` mostly create the SQL tables (or install the LDAP schema and create the nodes).
