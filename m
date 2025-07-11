From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.reditorsupport.r: unbreak
Date: Fri, 11 Jul 2025 06:45:34 +0000
Message-ID: <424081.rc2199780767@nixpkgs.nixlore.dev>
In-Reply-To: <424081.patch.31a99c4080b3@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev> <424081.patch.31a99c4080b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081#discussion_r2199780767
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -52,18 +52,27 @@
> [...]
> +  vscodeExtensions' = (
> +    lib.converge (
> +      extensions:
> +      lib.sort (a: b: a.outPath < b.outPath) (
> +        lib.unique (extensions ++ lib.concatMap (x: x.propagatedExtensions or [ ]) extensions)
> +      )
> +    ) vscodeExtensions
> +  );

Can you please document why we need this? The comment doesn't help.
