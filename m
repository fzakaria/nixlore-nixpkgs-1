From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 12:31:17 +0000
Message-ID: <406555.rc2426211480@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.1e1cef625b21@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.1e1cef625b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426211480
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uri/sexp.nix b/pkgs/development/ocaml-modules/uri/sexp.nix
> @@ -8,21 +8,21 @@
> [...]
> -      sexplib0
> -      uri
> -    ];
> -    doCheck = lib.versionAtLeast ocaml.version "4.08";
> -  }
> +  meta = uri.meta // {
> +    broken = lib.versionOlder ocaml.version "4.04";
> +  };

We should consider `uri.meta.broken` here as well:


```suggestion
  meta = uri.meta // {
    broken = uri.meta.broken or false || lib.versionOlder ocaml.version "4.04";
  };
```
