From: "kilesduli" <kilesduli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make cairo optional
Date: Tue, 21 Jan 2025 14:20:32 +0000
Message-ID: <375289.rc1923816623@nixpkgs.nixlore.dev>
In-Reply-To: <375289.rc1923743952@nixpkgs.nixlore.dev>
References: <375289@nixpkgs.nixlore.dev> <375289.rc1923743952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375289#discussion_r1923816623
X-GitHub-Login: kilesduli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -342,6 +343,12 @@ mkDerivation (finalAttrs: {
> [...]
>        libtiff
>      ]
> +    ++ lib.optionals withCairo [
> +      cairo
> +    ]
> +    ++ lib.optionals (withX && !withCairo) [
> +      libXft
> +    ]

Since Cairo support has already been made optional in this pull request, adding libXft as a fallback makes sense, even if Emacs plans to remove Cairo in the future. Otherwise, Emacs might run into font configuration issues.

Emacs has a lot of configuration options. Adding this option upstream can reduce the need for end users to modify Emacs manually. even though not many people use it.
