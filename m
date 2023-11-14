From: "narang99" <narang99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Tue, 14 Nov 2023 09:46:34 +0000
Message-ID: <267048.rc1392296761@nixpkgs.nixlore.dev>
In-Reply-To: <267048.rc1390510765@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.rc1390510765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1392296761
X-GitHub-Login: narang99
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

Done, thanks for the help. One last thing, can you help me understand `passthru.shell`? I saw the definition for `passthru` in nix manual, the definition itself is trivial and does not really give an intuition on what is going around with that.   
I tested it by removing the environment variable from the expression and it does not come up in `nix-shell`. How the nix-shell is interacting with passthru is not very clear to me from the definition [here](https://nixos.org/manual/nixos/stable/#test-opt-passthru) alone.
