From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 10:17:16 +0000
Message-ID: <329721.rc1713487609@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952629@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713487609
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +            --prefix PATH : "$xar/bin" \
> +            --suffix PATH : "$libxslt/bin" \
> +            --add-flags -- \
> +            --add-flags "$src/xar/test/run-all.py"
> +        '';
> +  };
> +
> +  passthru.updateScript = gitUpdater { };

It uses `src.meta.homepage`, which is different to `meta.homepage` – that’s how `fetchFromGitHub` etc. expose their repository URLs. So I don’t think this will actually work, unless I’m misunderstanding something.

What do you think about using `fetchFromGitHub` and `nix-update-script` instead? That would use the GitHub API directly for updates and also ensure that the sources match what’s in the repository.
