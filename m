From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: clean up dependencies, don't use applyPatches
Date: Tue, 20 May 2025 17:00:26 +0000
Message-ID: <407775.rc2098467335@nixpkgs.nixlore.dev>
In-Reply-To: <407775.rc2098435800@nixpkgs.nixlore.dev>
References: <407775@nixpkgs.nixlore.dev> <407775.rc2098435800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407775#discussion_r2098467335
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -42,16 +40,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Martichou";
> +    repo = "rquickshare";
> +    tag = "v${version}";
> +    hash = "sha256-DZdzk0wqKhVa51PgQf8UsAY6EbGKvRIGru71Z8rvrwA=";
>    };
>  
> +  patches = [ ./fix-pnpm-outdated-lockfile.patch ];

cargoPatches is just a short way of passing certain patches to *both* cargoDeps and the main derivation.
