From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Thu, 21 Dec 2023 00:55:58 +0000
Message-ID: <273769.rc1433320570@nixpkgs.nixlore.dev>
In-Reply-To: <273769.rc1428884283@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.rc1428884283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1433320570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -17,78 +18,92 @@ let
> [...]
> +  yarnOfflineCacheAppsRunner = fetchYarnDeps {
> +    yarnLock = "${src}/apps/peertube-runner/yarn.lock";
> +    hash = "sha256-9w3aLuiLs7SU00YwuE0ixfiD77gCakXT4YeRpfsgGz1=";
> +  };
> +
> +  outputs = [ "out" "cli" "runner" ];
> +
> +  nativeBuildInputs = [ brotli prefetch-yarn-deps jq nodePackages.npm which yarn ];

I don't think we should micro optimise to use nodejs-slim and then nodePackages.npm to substitute the missing features.

The optimization you are trying to achieve should probably be done in an overlay by replacing one of the those packages with the other and possible adding nodePackages.npm in a wrapper or so.
