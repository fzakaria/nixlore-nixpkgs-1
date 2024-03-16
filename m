From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sat, 16 Mar 2024 19:11:49 +0000
Message-ID: <284010.c2002093739@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2002093739
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I tried compiling version `125.3` and got the following error when compiling `tree-sitter`:
> > > ```
> > > error: couldn't read /build/cargo-vendor-dir/tree-sitter-0.20.100/binding_rust/../../cli/src/generate/templates/alloc.h: No such file or directory (os error 2)
> > >   --> /build/cargo-vendor-dir/tree-sitter-0.20.100/binding_rust/lib.rs:47:32
> > >    |
> > > 47 | pub const ALLOC_HEADER: &str = include_str!("../../cli/src/generate/templates/alloc.h");
> > >    |                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> > >    |
> > >    = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)
> > > 
> > > error: could not compile `tree-sitter` (lib) due to previous error
> > > warning: build failed, waiting for other jobs to finish...
> > > error: builder for '/nix/store/62q22p4dq6in7nph6p5jc4pmqsyh7c90-zed-0.125.3.drv' failed with exit code 101
> > > error: 1 dependencies of derivation '/nix/store/275bcxl68nz6sf19nnkhdb90g6wghs2z-system-path.drv' failed to build
> > > ```
> >
> >
> > This is by the tree-sitter dependency (happens to me) 0.20.100: [#284010 (comment)](https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1975012319)
>
> It seems that tree-sitter 0.22.0 released recently changed this particular bit of the code ([tree-sitter/tree-sitter@0a5a564](https://github.com/tree-sitter/tree-sitter/commit/0a5a564ea792a04ed3e213045dd7a1ae233b7c84)), so it might be worth waiting until Zed updates to the latest tree-sitter version and trying again.
>
> **Edit:** Can confirm Zed now compiles when applying the following patch to the tree-sitter version used by Zed (taking from the commit above):
>
> ```diff
> diff --git a/cli/src/generate/mod.rs b/cli/src/generate/mod.rs
> index 21c9555e..ea850c8d 100644
> --- a/cli/src/generate/mod.rs
> +++ b/cli/src/generate/mod.rs
> @@ -41,6 +41,8 @@ struct GeneratedParser {
>      node_types_json: String,
>  }
>  
> +pub const ALLOC_HEADER: &str = include_str!("./templates/alloc.h");
> +
>  pub fn generate_parser_in_directory(
>      repo_path: &Path,
>      grammar_path: Option<&str>,
> @@ -122,7 +124,7 @@ pub fn generate_parser_in_directory(
>  
>      write_file(&src_path.join("parser.c"), c_code)?;
>      write_file(&src_path.join("node-types.json"), node_types_json)?;
> -    write_file(&header_path.join("alloc.h"), tree_sitter::ALLOC_HEADER)?;
> +    write_file(&header_path.join("alloc.h"), ALLOC_HEADER)?;
>      write_file(&header_path.join("array.h"), tree_sitter::ARRAY_HEADER)?;
>      write_file(&header_path.join("parser.h"), tree_sitter::PARSER_HEADER)?;
>  
> diff --git a/lib/binding_rust/lib.rs b/lib/binding_rust/lib.rs
> index 65bed75b..0ec9a8a0 100644
> --- a/lib/binding_rust/lib.rs
> +++ b/lib/binding_rust/lib.rs
> @@ -44,7 +44,6 @@ pub const LANGUAGE_VERSION: usize = ffi::TREE_SITTER_LANGUAGE_VERSION as usize;
>  pub const MIN_COMPATIBLE_LANGUAGE_VERSION: usize =
>      ffi::TREE_SITTER_MIN_COMPATIBLE_LANGUAGE_VERSION as usize;
>  
> -pub const ALLOC_HEADER: &str = include_str!("../../cli/src/generate/templates/alloc.h");
>  pub const ARRAY_HEADER: &str = include_str!("../src/array.h");
>  pub const PARSER_HEADER: &str = include_str!("../src/parser.h");
>  
> ```
How would I go about using this patched version when compiling Zed ?
