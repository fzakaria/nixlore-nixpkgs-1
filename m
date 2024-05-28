From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:19:20 +0000
Message-ID: <296697.rc1617581489@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617581489
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    (
> +      cd node_modules/.pnpm/node_modules/v-code-diff
> +      node scripts/postinstall.js
> +    )
> +  '';
> +
> +  postBuild = ''
> +    pnpm build --reporter=ndjson

This `--reporter=ndjson` doesn't seem to do much, because `pnpm build` here is just a script that immediately invokes `pnpm -r build` and `--reported=ndjson` does not get passed to it. Also, why is this `postBuild`? That's clearly the main build step.
