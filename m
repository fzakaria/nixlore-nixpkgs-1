From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 12:24:28 +0000
Message-ID: <412710.rc2197579571@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196283159@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196283159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2197579571
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  version = "3.4.0";
> +  src = fetchFromGitHub {
> +    owner = "sergi0g";
> +    repo = "cup";
> +    tag = "v${version}";
> +    hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
> +  };
> +  web = stdenvNoCC.mkDerivation (finalAttrs: {

I let this slide since I remember frequently seeing this pattern with pnpm in the past. I even grepped for similar patterns for bun in nixpkgs before merging this. Yes, just because it _has_ been allowed before doesn't mean it _should_ be allowed. This s is however from May and the it still did build on both linux and darwin.

I'll be more careful in enforcing multistage fods going forward. :+1:
