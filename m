From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.reditorsupport.r: unbreak
Date: Fri, 11 Jul 2025 12:57:55 +0000
Message-ID: <424081.rc2200666768@nixpkgs.nixlore.dev>
In-Reply-To: <424081.rc2199780767@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev> <424081.rc2199780767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081#discussion_r2200666768
X-GitHub-Login: Pandapip1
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

Sure, that seems reasonable.
