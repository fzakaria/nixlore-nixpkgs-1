From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Sun, 12 Nov 2023 22:34:10 +0000
Message-ID: <267048.rc1390497136@nixpkgs.nixlore.dev>
In-Reply-To: <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1390497136
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -96,10 +97,19 @@ pub fn check_values(
> [...]
> -
> -    let result = command
> -        .output()
> -        .context(format!("Failed to run command {command:?}"))?;
> +    command.arg("-");
> +    let mut child = command
> +        .spawn()
> +        .unwrap_or_else(|err| panic!("failed to run command '{:?}': {}", stringify!(command), err));

We're using the [anyhow](https://docs.rs/anyhow/latest/anyhow/) crate for error handling. As such, every function returns an `anyhow::Result` (although wrapped) and we shouldn't `panic` (which circumvents `Result`). Arguably that's a design choice to be questioned, since these errors aren't really recoverable, but let's have that another time :)

So using [`?`](https://doc.rust-lang.org/rust-by-example/std/result/question_mark.html) we could just do this here:
```rust
let mut child = command.spawn()?;
```

However, to improve the context, we can use `anyhow`'s `.context`:

```suggestion
        .context(format!("Failed to spawn command '{command:?}'"))?;
```

Similarly, the `expect`'s below also call `panic` underneath. Using `.context` and `?` should allow avoiding that.
