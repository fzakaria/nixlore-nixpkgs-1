From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 12:41:00 +0000
Message-ID: <290715.rc1590301838@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590281461@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590281461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590301838
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      src = fetchurl {
> +        url = "https://registry.npmjs.org/pnpm/-/pnpm-9.0.6.tgz";
> +        hash = "sha256-BiTjDv+GbN6zY7FQYb23/ZQlsXvBu0LCL19O/eoh9rM=";
> +      };
> +    };
> +  };
> +
> +  pnpms = builtins.mapAttrs (_: value: nodePackages.pnpm.overrideAttrs value) pinnedVersions;

They are *technically* accessible already using `fetchPnpmDeps_${version}.pnpm`. I don't think `nodePackages` supports versioned packages like this, though, correct me if I am wrong.
