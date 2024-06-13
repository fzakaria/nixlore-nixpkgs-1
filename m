From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] where-is-my-sddm-theme: 1.9.1 -> 1.9.2
Date: Thu, 13 Jun 2024 21:34:20 +0000
Message-ID: <319311.rc1638975030@nixpkgs.nixlore.dev>
In-Reply-To: <319311.patch.165080a7138a@nixpkgs.nixlore.dev>
References: <319311@nixpkgs.nixlore.dev> <319311.patch.165080a7138a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319311#discussion_r1638975030
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
> @@ -31,51 +31,52 @@ in
> [...]
> -    ++ lib.optional (lib.elem "qt5" variants) [ libsForQt5.qtgraphicaleffects ]
> -    ++ lib.optional (lib.elem "qt6" variants) [
> -      qt6.qt5compat
> -      qt6.qtsvg
> -    ];
> +    propagatedUserEnvPkgs =
> +      [ ]
> +      ++ lib.optional (lib.elem "qt5" variants) [ libsForQt5.qtgraphicaleffects ]

```suggestion
      ++ lib.optionals (lib.elem "qt5" variants) [ libsForQt5.qtgraphicaleffects ]
```
