From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: support registry mirror
Date: Mon, 28 Oct 2024 15:50:47 +0000
Message-ID: <351893.rc1819317458@nixpkgs.nixlore.dev>
In-Reply-To: <351893.patch.d85db2c1f1f0@nixpkgs.nixlore.dev>
References: <351893@nixpkgs.nixlore.dev> <351893.patch.d85db2c1f1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351893#discussion_r1819317458
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -82,6 +82,7 @@
>                  --ignore-scripts \
>                  ${lib.escapeShellArgs filterFlags} \
>                  ${lib.escapeShellArgs pnpmInstallFlags} \
> +                --registry="$NIX_NPM_REGISTRY" \

I assume this is a no-op when this variable is unset/empty?
