From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:29:46 +0000
Message-ID: <285089.rc1477490404@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477109148@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477109148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477490404
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +                "Node in {} is not an attribute path value node: {attrpath_value_node:?}",
> +                self.path.display()
> +            )
> +        }
> +        // attrpath_value_node looks like "foo.bar = 10;"
> +
> +        // unwrap is fine because we confirmed that we can cast with the above check
> +        Ok(Some(ast::AttrpathValue::cast(attrpath_value_node).unwrap()))

Unfortunately `cast` consumes `attrpath_value_node`, so if we try to do
```rust
        if let Some(attrpath_value_ast_node) = ast::AttrpathValue::cast(attrpath_value_node) {
            Ok(Some(attrpath_value_ast_node))
        } else {
            anyhow::bail!(
                "Node in {} is not an attribute path value node: {attrpath_value_node:?}",
                self.path.display()
            )
        }
```
We'll get a borrow checker error:
```
    Checking nixpkgs-check-by-name v0.1.0 (/home/tweagysil/src/nixpkgs/by-name/pkgs/test/nixpkgs-check-by-name)
error[E0382]: borrow of moved value: `attrpath_value_node`
   --> src/nix_file.rs:180:66
    |
169 |         let Some(attrpath_value_node) = attrpath_node.parent() else {
    |                  ------------------- move occurs because `attrpath_value_node` has type `rowan::SyntaxNode<NixLanguage>`, which does not implement the `Copy` trait
...
176 |         if let Some(attrpath_value_ast_node) = ast::AttrpathValue::cast(attrpath_value_node) {
    |                                                                         ------------------- value moved here
...
180 |                 "Node in {} is not an attribute path value node: {attrpath_value_node:?}",
    |                                                                  ^^^^^^^^^^^^^^^^^^^^^^^ value borrowed here after move
    |
    = note: this error originates in the macro `$crate::__export::format_args` which comes from the expansion of the macro `anyhow::bail` (in Nightly builds, run with -Z macro-backtrace for more info)
help: consider cloning the value if the performance cost is acceptable
    |
176 |         if let Some(attrpath_value_ast_node) = ast::AttrpathValue::cast(attrpath_value_node.clone()) {
    |                                                                                            ++++++++
```
Could do the `clone` as suggested by the error message, but feels a bit pointless to clone when it shouldn't be necessary. I believe the `rnix` crate should really have a way to work with non-owned values.
