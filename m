From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Tue, 18 Nov 2025 15:49:12 +0000
Message-ID: <423867.rc2538726448@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2535324496@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2535324496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2538726448
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,729 @@
> [...]
> +          ++ lib.optional needsGenCredentialsUnit "dawarich-init-credentials.service"
> +          ++ commonUnits;
> +          requires = lib.optional needsGenCredentialsUnit "dawarich-init-credentials.service" ++ commonUnits;
> +          wantedBy = [ "dawarich.target" ];
> +          description = "Dawarich web";
> +          environment = env;
> +          script = ''
> +            ${loadCredentialsIntoEnv}

We're already using systemd credentials to read the files, this is just to load them into env variables (dawarich requires the env variables to have the content rather than the path to the files).
We're using `systemd-creds cat` for this.
