From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Sun, 12 Nov 2023 23:49:57 +0000
Message-ID: <267048.rc1390510765@nixpkgs.nixlore.dev>
In-Reply-To: <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1390510765
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -96,10 +97,19 @@ pub fn check_values(
> [...]
> +        .spawn()
> +        .unwrap_or_else(|err| panic!("failed to run command '{:?}': {}", stringify!(command), err));
> +    let mut stdin = child.stdin.take().expect("Failed to open stdin");
> +    std::thread::spawn(move || {
> +        stdin
> +            .write_all(EXPR.as_bytes())
> +            .expect("Failed to write to stdin");
> +    });

I originally suggested doing it this way, but this turns out to be a bit unfortunate, having to spawn a process just to write a constant file. I thought a bit about this and I think it could be nicer by letting Nix write the file to the `/nix/store` and passing its path to the program, which we can do by changing the `default.nix` like this:

```diff
diff --git a/pkgs/test/nixpkgs-check-by-name/default.nix b/pkgs/test/nixpkgs-check-by-name/default.nix
index 0d4e2fcc48a7..006f6971c337 100644
--- a/pkgs/test/nixpkgs-check-by-name/default.nix
+++ b/pkgs/test/nixpkgs-check-by-name/default.nix
@@ -4,9 +4,13 @@
   nix,
   rustfmt,
   clippy,
+  makeWrapper,
   mkShell,
 }:
 let
+
+  runtimeExprPath = ./src/eval.nix;
+
   package =
     rustPlatform.buildRustPackage {
       name = "nixpkgs-check-by-name";
@@ -16,7 +20,9 @@ let
         nix
         rustfmt
         clippy
+        makeWrapper
       ];
+      env.NIX_CHECK_BY_NAME_EXPR_PATH = "${runtimeExprPath}";
       # Needed to make Nix evaluation work inside the nix build
       preCheck = ''
         export TEST_ROOT=$(pwd)/test-tmp
@@ -34,7 +40,12 @@ let
         cargo fmt --check
         cargo clippy -- -D warnings
       '';
+      postInstall = ''
+        wrapProgram $out/bin/nixpkgs-check-by-name \
+          --set NIX_CHECK_BY_NAME_EXPR_PATH "$NIX_CHECK_BY_NAME_EXPR_PATH"
+      '';
       passthru.shell = mkShell {
+        env.NIX_CHECK_BY_NAME_EXPR_PATH = toString runtimeExprPath;
         inputsFrom = [ package ];
       };
     };
```

This uses:
- `.env` to set `NIX_CHECK_BY_NAME_EXPR_PATH` for the build and the shell
- `wrapProgram --set` to propagate the environment variable to the resulting binary

Having this environment variable available in the program, you can pass its value as the argument instead of `-`.

Not only does this allow getting rid of the `spawn`, but it also makes it much easier to reproduce the command, since people can can the exact same expression via the store path in the argument :D
