From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Thu, 08 May 2025 09:54:26 +0000
Message-ID: <402167.rc2079365496@nixpkgs.nixlore.dev>
In-Reply-To: <402167.rc2072424566@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev> <402167.rc2072424566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2079365496
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -36,17 +36,31 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
> +  # Some tests fail when types aren't explicitly specified, but which can't be
> +  # reproduced inside the REPL.
> +  # Likely related to https://github.com/evcxr/evcxr/issues/295
> +  postConfigure = ''
> +    substituteInPlace evcxr/tests/integration_tests.rs \
> +      --replace-fail "let var2 = String" "let var2: String = String"           `# code_completion` \

> Are both using the same cargo settings (i.e. release build and all that)?

Yes, I'm on `nixos-unstable` and although I'm using [rust-overlay](https://github.com/oxalica/rust-overlay), nixpkgs's Rust toolchain and my system's are the same:

```shellSession
$ cargo --version
cargo 1.86.0 (adf9b6ad1 2025-02-28)

$ rustc --version
rustc 1.86.0 (05f9846f8 2025-03-31)
```
```shellSession
$ nix-shell --pure -p rustc cargo -I nixpkgs=https://github.com/eljamm/nixpkgs/archive/687ebf4459dfbd2e278505fc84c3c1cccdd0a93e.tar.gz

[nix-shell:~/nixpkgs/.worktree/evcxr]$ cargo --version
cargo 1.86.0 (adf9b6ad1 2025-02-28)

[nix-shell:~/nixpkgs/.worktree/evcxr]$ rustc --version
rustc 1.86.0 (05f9846f8 2025-03-31) (built from a source tarball)
```

Still can't reproduce this after adding `rustc` to the PATH. Example:

```shellSession
nix-shell --pure -p evcxr -I nixpkgs=https://github.com/eljamm/nixpkgs/archive/687ebf4459dfbd2e278505fc84c3c1cccdd0a93e.tar.gz
```
```shellSession
[nix-shell:~/nixpkgs/.worktree/evcxr]$ evcxr --version
evcxr_repl 0.19.0
[nix-shell:~/nixpkgs/.worktree/evcxr]$ evcxr
Welcome to evcxr. For help, type :help
>> let a = "foo".to_owned() + "bar";
>> a
"foobar"
>>
```
