From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 20:08:59 +0000
Message-ID: <415666.rc2138687436@nixpkgs.nixlore.dev>
In-Reply-To: <415666.rc2138650112@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev> <415666.rc2138650112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#discussion_r2138687436
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1,5 +1,46 @@
> [...]
> +          nullOr
> +          oneOf
> +          path
> +          str
> +          ;
> +      };
> +in
> +lib.optionalAttrs pkgs.config.allowAliases aliases

Depends on whether this file is imported by `callPackages` or not.

I assumed it wasn't, since `pkgs` was used explicitly for everything else, but I'll double check.
