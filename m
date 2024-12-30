From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] ghostty: init at 1.0.1
Date: Mon, 30 Dec 2024 09:25:35 +0000
Message-ID: <369046.rc1899408199@nixpkgs.nixlore.dev>
In-Reply-To: <369046.rc1899120789@nixpkgs.nixlore.dev>
References: <369046@nixpkgs.nixlore.dev> <369046.rc1899120789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369046#discussion_r1899408199
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +      "out"
> +      "man"
> +      "shell_integration"
> +      "terminfo"
> +    ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    # Issues finding the SDK in the sandbox
> +    broken = stdenv.hostPlatform.isDarwin;

As one of the maintainers, I feel that #369080 was merged *way* too hastily and in complete disregard to normal levels of procedural scrutiny that is expected in Nixpkgs. 

It was merged with so much haste that, in fact, the nix-owners CI didn't even *notify* the three original maintainers (including yours truly) about the PR's existence, and there's been essentially no feedback or polish done as a result. As such, I agree with a revert, and we need to do it more thoroughly and methodically next time.
