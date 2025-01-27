From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 27 Jan 2025 14:54:05 +0000
Message-ID: <372170.rc1930662465@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1930662465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
> +  program =
> +    types.coercedTo (
> +      types.package
> +      // {
> +        # require mainProgram for this conversion
> +        check = v: v.type or null == "derivation" && v ? meta.mainProgram;
> +      }

Style nit: Putting this in a variable would improve readability (though also negligibly decrease performance)
