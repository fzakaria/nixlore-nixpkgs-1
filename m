From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 19 May 2024 09:54:57 +0000
Message-ID: <290715.rc1605993867@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605900091@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605900091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605993867
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -33,66 +30,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -      dontConfigure = true;
> -      dontBuild = true;
> -      outputHashMode = "recursive";
> -      outputHash = "sha256-PogE8uf3W5cKSCqFHMz7FOvT7ONUP4FiFWGBgtk3UC8=";
> -    };
> +  pnpmDeps = pnpm_8.fetchDeps {
> +    inherit (finalAttrs) pname version src patches ELECTRON_SKIP_BINARY_DOWNLOAD;

Seems like this doesn't have any effect for `pnpm.fetchDeps` so I just removed this.
