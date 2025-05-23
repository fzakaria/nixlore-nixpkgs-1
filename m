From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 16:09:49 +0000
Message-ID: <409140.rc2104933243@nixpkgs.nixlore.dev>
In-Reply-To: <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2104933243
X-GitHub-Login: wolfgangwalther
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

The update script won't be accessible, because `frontend` is not exposed as an attribute anywhere. There must be a better pattern for that somewhere.
