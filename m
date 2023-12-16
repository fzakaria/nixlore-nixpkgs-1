From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Sat, 16 Dec 2023 18:39:27 +0000
Message-ID: <273769.rc1428884283@nixpkgs.nixlore.dev>
In-Reply-To: <273769.patch.1bdbfd577811@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.patch.1bdbfd577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1428884283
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

```suggestion
  nativeBuildInputs = [ brotli prefetch-yarn-deps jq nodejs which yarn ];
```
the difference between nodejs and nodejs-slim is npm and using it from nodePackages is not preferable mostly because the mess it is
