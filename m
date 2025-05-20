From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: clean up dependencies, don't use applyPatches
Date: Tue, 20 May 2025 22:23:00 +0000
Message-ID: <407775.rc2098964446@nixpkgs.nixlore.dev>
In-Reply-To: <407775.rc2098435800@nixpkgs.nixlore.dev>
References: <407775@nixpkgs.nixlore.dev> <407775.rc2098435800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407775#discussion_r2098964446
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

The main derivation *has* to have both pnpm patches and cargo patches.
Since the setup-hooks detect lockfile mismatches, if we apply a patch to the lockfile in cargoDeps we have to apply them to the main derivation. This is what `cargoPatches` is made for. I don't really like it, but oh well.
For pnpm lockfile patches too, we have to ensure we pass the them to both the `pnpmDeps` FOD and the main derivation to not trip up the lockfile mismatch detection. There is no special `pnpmPatches` attribute. (`cargoPatches` is just a `buildRustPackage` feature).
