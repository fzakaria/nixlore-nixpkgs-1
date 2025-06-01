From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pushlog: init at 0.3.1 (pkg+module)
Date: Sun, 01 Jun 2025 09:46:03 +0000
Message-ID: <412677.rc2118950866@nixpkgs.nixlore.dev>
In-Reply-To: <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev> <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677#discussion_r2118950866
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/pushlog.nix b/nixos/modules/services/logging/pushlog.nix
> @@ -0,0 +1,171 @@
> [...]
> +          with types;
> +          attrsOf (enum [
> +            (-2)
> +            (-1)
> +            0
> +            1
> +            2
> +          ]);

This is better expressed as:

```suggestion
          attrsOf (ints.between (-2) 2);
```
