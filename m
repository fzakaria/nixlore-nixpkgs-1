From: "narang99" <narang99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Mon, 13 Nov 2023 09:15:55 +0000
Message-ID: <267048.rc1390809989@nixpkgs.nixlore.dev>
In-Reply-To: <267048.rc1390510765@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.rc1390510765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1390809989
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

Yea sounds good, I'll make the changes. One thing, can you describe what `makeWrapper` does? I tried looking through it but am not very used to jumping around nix code right now (not very good with nix also :( ).   
Just need to know the intention of that specific part, so that I can figure out what the code is doing easily. The whole `wrapProgram` thing is slightly confusing, on first sight, I probably would have simply set the env and hoped the executable would be called with it...
