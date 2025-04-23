From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moon: modernize, 1.34.3 -> 1.35.0, move to by-name
Date: Wed, 23 Apr 2025 09:03:38 +0000
Message-ID: <400259.rc2055593376@nixpkgs.nixlore.dev>
In-Reply-To: <400259.patch.0790ac9ce71f@nixpkgs.nixlore.dev>
References: <400259@nixpkgs.nixlore.dev> <400259.patch.0790ac9ce71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400259#discussion_r2055593376
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    let
> +      emulator = stdenv.hostPlatform.emulator buildPackages;
> +    in
> +    ''
> +      installShellCompletion --cmd moon \
> +        --bash <(${emulator} $out/bin/moon completions bash) \
> +        --fish <(${emulator} $out/bin/moon completions fish) \
> +        --zsh <(${emulator} $out/bin/moon completions zsh)

Seems to be failing on this
```suggestion
        --bash <(${emulator} $out/bin/moon completions --shell bash) \
        --fish <(${emulator} $out/bin/moon completions --shell fish) \
        --zsh <(${emulator} $out/bin/moon completions --shell zsh)
```
https://github.com/moonrepo/moon/blob/d671a46aab1a148e0fc4ae3eb370380d5b7f87e0/crates/app/src/commands/completions.rs#L11-L15
