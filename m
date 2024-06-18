From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 1.9.3 -> 1.46.0, repackage with pnpm.fetchDeps
Date: Tue, 18 Jun 2024 12:50:24 +0000
Message-ID: <319310.rc1644412158@nixpkgs.nixlore.dev>
In-Reply-To: <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev> <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310#discussion_r1644412158
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    hash = "sha256-4Lxygi8LyBFoudNJYmo6wzswmtuv5uBm48eCuJm9hRw=";
> +  };
> +
> +  # this can be removed when pnpm in nixpkgs is new enough for n8n
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    jq '.packageManager = "pnpm@${pnpm.version}"' package.json | sponge package.json

This should be replaced with `removePackageManagerVersion` after https://github.com/NixOS/nixpkgs/pull/317739 is merged.
