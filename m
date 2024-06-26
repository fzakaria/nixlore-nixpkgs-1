From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 1.9.3 -> 1.46.0, repackage with pnpm.fetchDeps
Date: Wed, 26 Jun 2024 17:39:19 +0000
Message-ID: <319310.rc1655283408@nixpkgs.nixlore.dev>
In-Reply-To: <319310.rc1655277707@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev> <319310.rc1655277707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310#discussion_r1655283408
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    repo = "n8n";
> +    rev = "n8n@${finalAttrs.version}";
> +    hash = "sha256-4Lxygi8LyBFoudNJYmo6wzswmtuv5uBm48eCuJm9hRw=";
> +  };
> +
> +  # this can be removed when pnpm in nixpkgs is new enough for n8n
> +  postPatch = ''
> +    jq '.packageManager = "pnpm@${pnpm.version}"' package.json | sponge package.json

Nice! Also 1.46.0 is the latest, I'm updating.
