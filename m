From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] ghostty: init at 1.0.1
Date: Mon, 30 Dec 2024 15:50:05 +0000
Message-ID: <369046.rc1899635690@nixpkgs.nixlore.dev>
In-Reply-To: <369046.rc1899120789@nixpkgs.nixlore.dev>
References: <369046@nixpkgs.nixlore.dev> <369046.rc1899120789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369046#discussion_r1899635690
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

> As such, I agree with a revert, and we need to do it more thoroughly and methodically next time.

Same here, but @getchoo said in my discord direct messages: `I don’t see much point in reverting it in unstable. if it works it’s fine` which make me decide both sides we should because this is a dmg and not really throught out also doesn't help reproducibility and we shouldn't if it works.
