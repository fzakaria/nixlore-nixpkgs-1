From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:43:51 +0000
Message-ID: <385145.rc1986340666@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986340666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
> @@ -0,0 +1,110 @@
> [...]
> +$ nix-shell -p opencloud
> +$ mkdir scratch/
> +$ cd scratch/
> +$ opencloud init --config-path . --admin-password "changeme"
> +```
> +
> +You may need to pass `--insecure true` or provide the `OC_INSECURE = true;`
> +to [`services.opencloud.environment`][mod-envFile], if TLS certificates are

We should recommend this by default. Most modules in NixOS don't manage their own certs because it is not feasible and doesn't scale.
