From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 12:18:21 +0000
Message-ID: <406555.rc2426179429@nixpkgs.nixlore.dev>
In-Reply-To: <406555.patch.1e1cef625b21@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.patch.1e1cef625b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426179429
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
> @@ -20,48 +20,48 @@
> [...]
> +      runHook postInstall
> +    '';
>  
> +    meta = {
> +      broken = args ? minimumOCamlVersion && lib.versionOlder ocaml.version args.minimumOCamlVersion;
>      }
> -  )
> +    // args.meta;

I think we should do something like to keep this working if someone adds `broken` to `args.meta`:

```suggestion
    meta = args.meta // {
      broken = args.meta.broken or false || (args ? minimumOCamlVersion && lib.versionOlder ocaml.version args.minimumOCamlVersion);
    };
```
