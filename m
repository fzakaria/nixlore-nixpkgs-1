From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sun, 17 Nov 2024 00:10:29 +0000
Message-ID: <354304.rc1845262718@nixpkgs.nixlore.dev>
In-Reply-To: <354304.rc1845235105@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev> <354304.rc1845235105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#discussion_r1845262718
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix b/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
> @@ -1,62 +1,77 @@
> [...]
> -  testRustSrc = /* rust */ ''
> -    fn main() {
> -      let mut var = vec![None];
> -      var.push(Some("hello".to_owned()));
> -    }
> -  '';
> +    testRustSrc = # Rust
> +      ''

> but, I find it helpful for looking at these scripts that are embedded in nix files.

I know that, but comments should not be inserted in an odd location where human will never do. I don't like optimizing machine readability with the cost of human readability. Typically line comments are used like this, which is acceptable for me:
```nix
{
  # Rust
  testRustSrc = ''
    ...
  '';
}
```

If your treesitter highlighting does not recognize this, you can ask upstream to support this hint position. It is possible because I [did it some years ago](https://github.com/oxalica/tree-sitter-nix/blob/master/queries/nvim-injections.scm)[^1] with nvim-treesitter queries.


[^1]: Though I'm not using it now because of the disappointment of their ecosystem, where every editors use a slightly different query language and editor is tightly coupled with a single version of parser implementation of each language.
