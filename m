From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Update bundled tree-sitter parsers
Date: Mon, 20 May 2024 18:26:18 +0000
Message-ID: <312312.c2120978237@nixpkgs.nixlore.dev>
In-Reply-To: <312312@nixpkgs.nixlore.dev>
References: <312312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312312#issuecomment-2120978237
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing for me using `neovim-unwrapped`, anyone else having the same issue?

```console
       … while evaluating derivation 'bash-grammar-neovim-9ca81b0'
         whose name attribute is located at /nix/store/r8nhgnkxacbnf4kv8kdi8b6ks3k9b16i-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'src' of derivation 'bash-grammar-neovim-9ca81b0'
         at /nix/store/r8nhgnkxacbnf4kv8kdi8b6ks3k9b16i-source/pkgs/by-name/ne/neovim-unwrapped/package.nix:179:31:
          178|           ${tree-sitter.buildGrammar {
          179|             inherit (grammar) src;
             |                               ^
          180|             version = "neovim-${finalAttrs.version}";

       error: attribute 'src' missing
       at /nix/store/r8nhgnkxacbnf4kv8kdi8b6ks3k9b16i-source/pkgs/by-name/ne/neovim-unwrapped/package.nix:179:31:
          178|           ${tree-sitter.buildGrammar {
          179|             inherit (grammar) src;
             |                               ^
          180|             version = "neovim-${finalAttrs.version}";
       Did you mean url?
```
