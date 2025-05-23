From: "DerrikMilligan" <DerrikMilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 18:59:47 +0000
Message-ID: <409140.rc2105252918@nixpkgs.nixlore.dev>
In-Reply-To: <409140.rc2104933243@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.rc2104933243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2105252918
X-GitHub-Login: DerrikMilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdt-client/package.nix b/pkgs/by-name/rd/rdt-client/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    pname = "${pname}-frontend";
> +    src = "${src}/client";
> +    npmDepsHash = "sha256-QChMUzIj2m6E2U0CRmuyKAvP/gE5Wp8SqHxFFFz9abQ=";
> +
> +    # Need to override the output path defined in client/angular.json
> +    npmBuildFlags = "-- --output-path=${placeholder "out"}/dist";
> +
> +    passthru.updatescript = nix-update-script { };

I was trying to go off of how Jellyfin did this for the `update.sh`. This is my first dive into NixPkgs and I'm new to nix. If there is a better way to handle the frontend/backend and the update stuff I'm happy to try and do it differently. I tried to read the manual a lot and look for other packages that had similar setups.

I can take another look and see if there's a better way, unless you or someone else knows how I should approach this.
