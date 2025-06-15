From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: init at 5.14.1
Date: Sun, 15 Jun 2025 15:36:22 +0000
Message-ID: <400366.rc2148312838@nixpkgs.nixlore.dev>
In-Reply-To: <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
References: <400366@nixpkgs.nixlore.dev> <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400366#discussion_r2148312838
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-z9IvBpT+EmR0aTeP6bvIhDb9OIzW5miOdZ4EiyobGXo=";
> +
> +  # Upstream doesn't provide any lock file so we provide our own:
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';

It would be good to provide the lockfile upstream. (#327064)

Upstream discussion suggests it would be uncontroversial to add it back, now that a use case exists: https://github.com/nodejs/node-core-utils/issues/311
