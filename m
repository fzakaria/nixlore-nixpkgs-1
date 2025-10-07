From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 07 Oct 2025 00:39:07 +0000
Message-ID: <266880.rc2409037436@nixpkgs.nixlore.dev>
In-Reply-To: <266880.r3307933949@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.r3307933949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r2409037436
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuseal/web.nix b/pkgs/by-name/do/docuseal/web.nix
> @@ -0,0 +1,58 @@
> [...]
> +    fixup-yarn-lock yarn.lock
> +
> +    yarn config --offline set yarn-offline-mirror $offlineCache
> +
> +    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
> +    patchShebangs node_modules
> +
> +    # no idea how to patch this. instead we execute the two commands manually

This comment should be outside of the builder code and be a nix comment.
