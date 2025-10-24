From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 24 Oct 2025 13:57:32 +0000
Message-ID: <408414.rc2460621887@nixpkgs.nixlore.dev>
In-Reply-To: <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2460621887
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -1,125 +1,81 @@
> [...]
> +
> +  /**
> +    Attribute to be inserted as the default grammar updater.
> +  */
> +  updateScript = nix-update-script {
> +    extraArgs = [
> +      "--override-filename pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix"
> +    ];

```suggestion
    extraArgs = [
      "--override-filename"
      "pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix"
    ];
```

I had to change this, with the current args I ran into:
```
error:
       … while evaluating attribute 'cargo_deps'
         at «string»:42:3:
           41|   go_modules_old = pkg.go-modules.outputHash or null;
           42|   cargo_deps = pkg.cargoDeps.outputHash or null;
             |   ^
           43|   cargo_vendor_deps = pkg.cargoDeps.vendorStaging.outputHash or null;

       error: attribute '"--override-filename pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources"' missing
       at «string»:8:9:
            7|            (if args ? overlays then { overlays = [ ]; } else {});
            8|   pkg = (pkgs inputs)."--override-filename pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources"."nix";
             |         ^
            9|   sanitizePosition = x: x;
```

Maybe this needs further changes for grammar-specific args.
