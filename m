From: "TheRealKeto" <TheRealKeto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tre: 0.8.0 -> 0.9.0
Date: Sun, 19 Jan 2025 20:34:00 +0000
Message-ID: <365785.rc1921628422@nixpkgs.nixlore.dev>
In-Reply-To: <365785.rc1921076904@nixpkgs.nixlore.dev>
References: <365785@nixpkgs.nixlore.dev> <365785.rc1921076904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365785#discussion_r1921628422
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tre/package.nix b/pkgs/by-name/tr/tre/package.nix
> @@ -1,30 +1,56 @@
> [...]
>    ];
>  
> +  buildInputs =
> +    [
> +      gettext
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreFoundation

I thought I needed this, since it was part of the output of `otool`, but no errors occur. Removed in latest commit.
