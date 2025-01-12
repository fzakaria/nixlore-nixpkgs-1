From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 12 Jan 2025 20:18:39 +0000
Message-ID: <369283.rc1912529086@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1912529086
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
> @@ -0,0 +1,48 @@
> [...]
> +            lib.foldl' (acc: p: acc ++ lib.singleton p ++ expandTypstPkgs p.typstDeps) [ ] ps;
> +      in
> +      buildEnv {
> +        name = "${typst.name}-env";
> +
> +        paths = lib.unique (expandTypstPkgs preparedTypstPkgs);
> +
> +        buildInputs = [ makeBinaryWrapper ];

```suggestion
        nativeBuildInputs = [ makeBinaryWrapper ];
```
Again, if it's being executed, it goes to `nativeBuildInputs`. Though I guess in this case it's just a bash function so it doesn't matter too much.
