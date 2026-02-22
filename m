From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 22 Feb 2026 12:15:28 +0000
Message-ID: <376299.rc2837704284@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2837624921@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2837624921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2837704284
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +            '';
> +
> +          # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
> +          installPhase =
> +            args.installPhase or ''
> +              runHook preInstall
> +
> +              tar --sort=name \

It doesn't really have an effect on the end results. The main advantage as stated  by @Eveeifyeve is to reduce the FOD size.

I personally have a few mixed feelings as tar-compressing really takes a lot of compute on especially large dep-trees and takes forever on cross emulation. It also makes nix file based deduplication impossible.
