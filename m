From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 21:35:07 +0000
Message-ID: <290715.rc1605900091@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.444b9863a94d@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.444b9863a94d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605900091
X-GitHub-Login: SuperSandro2000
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

Maybe set ELECTRON_SKIP_BINARY_DOWNLOAD as default? otherwise it might be forgotten often.
