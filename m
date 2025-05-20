From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: clean up dependencies, don't use applyPatches
Date: Tue, 20 May 2025 20:23:06 +0000
Message-ID: <407775.rc2098807279@nixpkgs.nixlore.dev>
In-Reply-To: <407775.rc2098435800@nixpkgs.nixlore.dev>
References: <407775@nixpkgs.nixlore.dev> <407775.rc2098435800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407775#discussion_r2098807279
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

> cargoPatches is just a short way of passing certain patches to _both_ cargoDeps and the main derivation.

That's... disturbing. Can we do it at least to separate those patches in this exact case, or it won't work?

I don't like the idea of mixing all the patches together
