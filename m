From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zig: move passthru into a separate file & add fetcher
Date: Tue, 10 Jun 2025 11:29:32 +0000
Message-ID: <414567.rc2137645314@nixpkgs.nixlore.dev>
In-Reply-To: <414567.rc2137635036@nixpkgs.nixlore.dev>
References: <414567@nixpkgs.nixlore.dev> <414567.rc2137635036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414567#discussion_r2137645314
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackshades/package.nix b/pkgs/by-name/bl/blackshades/package.nix
> @@ -25,25 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -          runHook unpackPhase
> -          cd $sourceRoot
> -
> -          zig build --fetch
> -          mv $ZIG_GLOBAL_CACHE_DIR/p $out
> -        ''
> +      zig_0_14.fetchDeps {

i see, its because of args used by blackshades, ignore
