From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] ghostty: init at 1.0.1
Date: Sun, 29 Dec 2024 22:45:49 +0000
Message-ID: <369046.rc1899203794@nixpkgs.nixlore.dev>
In-Reply-To: <369046.rc1899120789@nixpkgs.nixlore.dev>
References: <369046@nixpkgs.nixlore.dev> <369046.rc1899120789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369046#discussion_r1899203794
X-GitHub-Login: getchoo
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

> For this couldn't the thing directly be patched until zig global is patched.

There would most likely be other changes required; it'd be best left to another PR

> https://github.com/NixOS/nixpkgs/pull/369080 was just merged, let's include it in this PR?

I'm not sure honestly. It lacks any testing (which I at least considered a blocker for stable support with the Linux version), the expression itself has a glaring issue in using a script based wrapper for no reason (this can affect startup time), and the postFixup is also a bit verbose. I'm not really sure why it was merged within an hour after no reviews :/
