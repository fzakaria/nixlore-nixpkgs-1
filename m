From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Wed, 18 Jun 2025 21:15:20 +0000
Message-ID: <417076.rc2155523821@nixpkgs.nixlore.dev>
In-Reply-To: <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2155523821
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nipap.nix b/nixos/modules/services/web-apps/nipap.nix
> @@ -0,0 +1,330 @@
> [...]
> +          in
> +          {
> +            description = "Neat IP Address Planner";
> +            after = [
> +              "network.target"
> +              "systemd-tmpfiles-setup.service"
> +            ] ++ lib.optional (cfg.settings.nipapd.db_host == "") "postgresql.service";
> +            requires = lib.optional (cfg.settings.nipapd.db_host == "") "postgresql.service";

This also needs adjustment eventually wrt to #403645.
