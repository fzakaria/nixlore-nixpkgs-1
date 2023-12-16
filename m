From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Sat, 16 Dec 2023 21:16:18 +0000
Message-ID: <273769.rc1428927007@nixpkgs.nixlore.dev>
In-Reply-To: <273769.rc1428884283@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.rc1428884283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1428927007
X-GitHub-Login: Izorkin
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

I didn't seem to notice a difference in the final output result.
I wanted to use this option so that I would not have to rebuild on local system 2 variants of the `nodejs` and `nodejs-slim` package (if they are not in the nixos cache).
