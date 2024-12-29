From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] ghostty: init at 1.0.1
Date: Sun, 29 Dec 2024 12:21:04 +0000
Message-ID: <369046.rc1899120789@nixpkgs.nixlore.dev>
In-Reply-To: <369046.patch.f7b11968ea1d@nixpkgs.nixlore.dev>
References: <369046@nixpkgs.nixlore.dev> <369046.patch.f7b11968ea1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369046#discussion_r1899120789
X-GitHub-Login: eveeifyeve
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

For this couldn't the thing directly be patched until zig global is patched.
