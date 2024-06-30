From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crate2nix: {0.14.0 -> 0.14.1, rewrite expression}
Date: Sun, 30 Jun 2024 16:53:00 +0000
Message-ID: <323620.rc1660216338@nixpkgs.nixlore.dev>
In-Reply-To: <323620.patch.62da9048d614@nixpkgs.nixlore.dev>
References: <323620@nixpkgs.nixlore.dev> <323620.patch.62da9048d614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323620#discussion_r1660216338
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +          nix-prefetch-git
> +        ]
> +      }
> +
> +      for shell in bash zsh fish
> +      do
> +        $out/bin/${meta.mainProgram} completions -s $shell
> +        installShellCompletion ${meta.mainProgram}.$shell || installShellCompletion --$shell _${meta.mainProgram}

Changes to `meta` shouldn't trigger a rebuild.
