From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 24 Oct 2025 15:32:50 +0000
Message-ID: <408414.rc2461038098@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2460725109@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2460725109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2461038098
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -1,125 +1,81 @@
> [...]
> +  language: attrs:
> +  lib.nameValuePair "tree-sitter-${language}" (
> +    {
> +      # Default to the source attr name as the language
> +      inherit language;
> +
> +      # Insert auto-update support
> +      passthru = { inherit updateScript; };

I guess we could change `version` to `"unstable"` explicitly for `{bibtex,crystal,dart,dot,erlang,factor,gowork,graphql,hjson,jsonnet,just,koka,ledger,make,nu,pioasm,proto,pug,rego,river,tera,wgsl,yang,zig}`.
That fixes the nix-update failures for them when combined with `--version skip`.
`tree-sitter-bitbake` still fails because it tries
```
trying https://github.com/amaanq/tree-sitter-bitbake/archive/vstable.tar.gz
  ...
curl: (22) The requested URL returned error: 404
```
Assuming my proposed `mkUpdateScript` is available in `grammar-sources.nix`, e.g.
```
  bitbake = {
    version = "1.1.0";
    url = "github:amaanq/tree-sitter-bitbake";
    hash = "sha256-PSI1XVDGwDk5GjHjvCJfmBDfYM2Gmm1KR4h5KxBR1d0=";
    passthru.updateScript = mkUpdateScript ["--version-regex" "v(.*)"];
  };
```
would work.
