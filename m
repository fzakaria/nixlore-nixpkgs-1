From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reposilite: init module
Date: Wed, 12 Feb 2025 16:48:43 +0000
Message-ID: <381197.rc1953046227@nixpkgs.nixlore.dev>
In-Reply-To: <381197.patch.dfaad22261b3@nixpkgs.nixlore.dev>
References: <381197@nixpkgs.nixlore.dev> <381197.patch.dfaad22261b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381197#discussion_r1953046227
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,418 @@
> [...]
> +      description = ''
> +        Working directory for Reposilite.
> +      '';
> +      default = "/var/lib/reposilite";
> +    };
> +
> +    extraArgs = lib.mkOption {
> +      type = lib.types.str;

```suggestion
      type = lib.types.listOf lib.types.str;
```
I think this makes for a slightly better API
