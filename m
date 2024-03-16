From: "PgBiel" <PgBiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sat, 16 Mar 2024 23:02:07 +0000
Message-ID: <284010.c2002172378@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2002172378
X-GitHub-Login: PgBiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would I go about using this patched version when compiling Zed ?

My setup for this was actually (comparatively) a bit clunky, as I basically forked the zed branch in https://github.com/tree-sitter/tree-sitter, applied the patch, then forked Zed, changed Cargo.toml to point to my tree-sitter fork, updated Cargo.lock with `cargo update`, updated `package.nix` and `Cargo.lock` in the PR to point to my Zed fork and use the correct hashes (by replacing them with empty strings and copying and pasting the correct hash values), and that was it.

But there's a simpler way to do this using Nix's patching capabilities. It took me a bit, but I could reduce the steps to these:

1. Create the file `treeSitterPatch.patch` alongside this PR's files (i.e. in the same folder as `package.nix`) with the following contents:

```diff
diff --git a/binding_rust/lib.rs b/binding_rust/lib.rs
index 65bed75b..0ec9a8a0 100644
--- a/binding_rust/lib.rs
+++ b/binding_rust/lib.rs
@@ -44,7 +44,6 @@ pub const LANGUAGE_VERSION: usize = ffi::TREE_SITTER_LANGUAGE_VERSION as usize;
 pub const MIN_COMPATIBLE_LANGUAGE_VERSION: usize =
     ffi::TREE_SITTER_MIN_COMPATIBLE_LANGUAGE_VERSION as usize;

-pub const ALLOC_HEADER: &str = include_str!("../../cli/src/generate/templates/alloc.h");
 pub const ARRAY_HEADER: &str = include_str!("../src/array.h");
 pub const PARSER_HEADER: &str = include_str!("../src/parser.h");
```

2. Add the following attribute to the derivation in `package.nix`:

```nix
  prePatch = ''
    patch -p1 -d $cargoDepsCopy/tree-sitter-0.20.100 -i ${./treeSitterPatch.patch}
  '';
```

3. Done, Zed should now build properly.

That should work while their tree-sitter version isn't updated to 0.22+.

(**EDIT:** I was using `$NIX_BUILD_TOP/cargo-vendor-dir/tree-sitter-0.20.100`, but it appears that's discouraged, as outlined in https://github.com/NixOS/nixpkgs/pull/191251 , so I switched to `$cargoDepsCopy/tree-sitter-0.20.100` instead. Let me know if it doesn't work.)
