From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: clean up dependencies, don't use applyPatches
Date: Tue, 20 May 2025 16:42:25 +0000
Message-ID: <407775.rc2098435800@nixpkgs.nixlore.dev>
In-Reply-To: <407775.patch.8a5a277122b6@nixpkgs.nixlore.dev>
References: <407775@nixpkgs.nixlore.dev> <407775.patch.8a5a277122b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407775#discussion_r2098435800
X-GitHub-Login: PerchunPak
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

Can we put it to `pnpmDeps.patches` only? Similar to `cargoPatches`

https://github.com/NixOS/nixpkgs/blob/f63fe4ce16d38af4997b0f7c4a4efd863953faef/pkgs/by-name/rq/rquickshare/package.nix#L72-L75
