From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] racket: refactor and add features, 8.14 -> 8.15, mark Darwin as `badPlatforms`
Date: Sat, 14 Dec 2024 19:20:02 +0000
Message-ID: <365194.rc1885362928@nixpkgs.nixlore.dev>
In-Reply-To: <365194.patch.1e81dc5584bc@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev> <365194.patch.1e81dc5584bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194#discussion_r1885362928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -1,209 +1,109 @@
> [...]
> +racket-minimal.overrideAttrs (
> +  finalAttrs: previousAttrs: {
> +    pname = "racket";
> +    version = "8.14";
> +
> +    src = previousAttrs.src.override {
> +      hash = "sha256-qrjMDbM27S04KAPHCK1VqV/FKkQ2yRL2FvfEnUhFriw=";
> +    };

Relying on finalAttrs.pname here is really none transparent and hard to understand.
