From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sat, 25 Jan 2025 19:57:52 +0000
Message-ID: <374944.rc1929601507@nixpkgs.nixlore.dev>
In-Reply-To: <374944.rc1929588828@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev> <374944.rc1929588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#discussion_r1929601507
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -19,91 +20,50 @@ let
> [...]
> +    inherit
> +      sources
> +      source
> +      pname
> +      version
> +      meta
> +      ;
> +  }

Might it make more sense to default to linux instead of darwin here? (for example, you might automagically gain WSL compat that way... I've had to specially manage WSL in the past, not sure if it returns true for isLinux here though!), so basically checking for hostPlatform.isDarwin and else'ing to Linux for the default.
