From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sun, 21 Dec 2025 11:00:59 +0000
Message-ID: <350065.rc2637748556@nixpkgs.nixlore.dev>
In-Reply-To: <350065.rc2636946002@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.rc2636946002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2637748556
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pnpm.configHook
> +  ];
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 2;
> +    hash = "sha256-dnpU0YDYCaFjZZY2NWYcoVgxA+zlp1Xg0zxsQgYq+Xw=";
> +  };

Currently it fails because you updated `pnpm` -> `fetchPnpmDeps` on the top, but still calling `pnpm.fetchDeps` instead of `fetchPnpmDeps`.
Also `pnpm` needs to be in `nativeBuildInputs` and should be in `fetchPnpmDeps`. (the latter is somewhat optional, if using the unpinned `pnpm` instead of pinned `pnpm_10`, it is not necessary)
