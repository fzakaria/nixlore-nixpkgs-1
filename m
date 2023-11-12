From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Sun, 12 Nov 2023 14:04:11 +0000
Message-ID: <267048.rc1390419177@nixpkgs.nixlore.dev>
In-Reply-To: <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1390419177
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -63,21 +63,29 @@ pub fn check_values(
> [...]
> +
>      let mut command = process::Command::new("nix-instantiate");
>      command
>          // Inherit stderr so that error messages always get shown
>          .stderr(process::Stdio::inherit())
>          // Clear NIX_PATH to be sure it doesn't influence the result
>          .env_remove("NIX_PATH")
> +        .stdin(process::Stdio::from(echo_out))

```suggestion
        .stdin(Stdio::piped())
```
