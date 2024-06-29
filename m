From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix impure configure phase
Date: Sat, 29 Jun 2024 06:00:40 +0000
Message-ID: <322799.rc1659610588@nixpkgs.nixlore.dev>
In-Reply-To: <322799.rc1659610155@nixpkgs.nixlore.dev>
References: <322799@nixpkgs.nixlore.dev> <322799.rc1659610155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322799#discussion_r1659610588
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -54,14 +54,14 @@ let
>  
>      strictDeps = true;
>  
> +    __structuredAttrs = true;

To avoid special cases for structured attributes by having them always enabled. Now that I think about it, probably makes more sense to use `configureScript` as a wrapper instead of overriding `configurePhase`.
