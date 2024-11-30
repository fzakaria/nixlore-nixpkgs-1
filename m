From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sat, 30 Nov 2024 06:10:57 +0000
Message-ID: <357229.rc1864103056@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1864103056
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanboard/package.nix b/pkgs/by-name/ka/kanboard/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "Kanban project management software";
> +    homepage = "https://kanboard.org";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ yzx9 ];

```suggestion
    maintainers = with lib.maintainers; [ yzx9 ];
    inherit (php.meta) platforms;
```
`mkDerivation` also doesn't set sensible platforms like some other builders, so we need to do it explicitly here
