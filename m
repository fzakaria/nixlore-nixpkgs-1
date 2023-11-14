From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Tue, 14 Nov 2023 04:05:44 +0000
Message-ID: <267048.rc1391959548@nixpkgs.nixlore.dev>
In-Reply-To: <267048.rc1390510765@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.rc1390510765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1391959548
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

Ah yes, there are [docs for `wrapProgram`](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper), which just calls `makeWrapper` (the shell function, not the Nix expression) underneath, for which there are also [docs](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper). Unfortunately it's not very well documented. The source is better in this case. While the docs mention the source file, I can also recommend using a command like
```
❯ nix-shell -p ripgrep

[nix-shell:~/src/nixpkgs]$ rg 'makeWrapper\(\)'
```
to locate shell commands in Nixpkgs. In this case it points to https://github.com/NixOS/nixpkgs/blob/5d6c73222280b7f69109dfa5c9572f4b74c3453c/pkgs/build-support/setup-hooks/make-wrapper.sh#L10-L35

In short: `wrapProgram foo <args>` replaces the binary `foo` with a shell wrapper that calls the original `foo` underneath, but with some changes according to `<args>`. In this case, I used `--env` to make it have an environment variable set when it runs.

We need this because the build runs in a completely isolated environment, which is shut down after the build is done. After the build, the binary is by default run with whatever environment variables the callers process has, which could be anything, even completely empty!

So if we want the program to also have some environment variable when it runs, it needs to be explicitly propagated from the build.

---

Admittedly this is still not ideal, because it should be possible to embed the Nix store path of the expression into the Rust binary itself, such that it doesn't need to read via an environment variable. This could be done with something like [`include_str!("expr-path")`](https://doc.rust-lang.org/std/macro.include_str.html), where you'd do something like this in the `default.nix` file:
```nix
preConfigure = ''
  echo -n "${runtimeExprPath}" > src/expr-path
'';
```
But this is also not that great because it makes it harder for the development shell to work correctly. I think the environment variable approach is cleaner.
