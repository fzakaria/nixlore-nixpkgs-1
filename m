From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n/input-method: add option for Gtk2 and Gtk3
Date: Thu, 24 Apr 2025 13:40:38 +0000
Message-ID: <401453.rc2058479975@nixpkgs.nixlore.dev>
In-Reply-To: <401453.patch.53440690a7d2@nixpkgs.nixlore.dev>
References: <401453@nixpkgs.nixlore.dev> <401453.patch.53440690a7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401453#discussion_r2058479975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
> @@ -91,18 +91,29 @@ in
> [...]
> +        cfg.package
> +      ]
> +      ++ lib.optionals [
> +        gtk2_cache
> +      ]
> +      ++ lib.optionals [
> +        gtk3_cache
> +      ];

```suggestion
      ++ lib.optional cfg.enableGtk2 gtk2_cache
      ++ lib.optional cfg.enableGtk3 gtk3_cache;
```
