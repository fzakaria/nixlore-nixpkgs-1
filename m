From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 20:37:03 +0000
Message-ID: <415666.rc2138727649@nixpkgs.nixlore.dev>
In-Reply-To: <415666.rc2138650112@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev> <415666.rc2138650112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#discussion_r2138727649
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

It is currently imported using `import ./formats.nix { inherit lib pkgs; }`:

https://github.com/NixOS/nixpkgs/blob/8e860188fd9d0a1f45cbdf8d1ffe33cb701616df/pkgs/pkgs-lib/default.nix#L8-L10


We could change that to use `callPackages`, but I'd rather not in this PR.

We could still add `config` to the args, but we'd have to update pkgs/pkgs-lib/default.nix, which again I'd prefer to avoid in this PR.
