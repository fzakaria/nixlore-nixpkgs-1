From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Mon, 24 Mar 2025 01:39:57 +0000
Message-ID: <388902.rc2009344806@nixpkgs.nixlore.dev>
In-Reply-To: <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2009344806
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -179,12 +186,18 @@ in
>              pkgs.hicolor-icon-theme # empty icon theme as a base
>            ];
>          }
> -        // lib.optionalAttrs (xSessionWrapper != null) {
> +
> +        (lib.mkIf cfg.gdm.xorg {
> +          GDM_X_SERVER_EXTRA_ARGS = toString (lib.filter (arg: arg != "-terminate") cfg.xserverArgs);

Can simplify `filter (x: x != y)` to `remove y`

https://noogle.dev/f/lib/lists/remove

```suggestion
          GDM_X_SERVER_EXTRA_ARGS = toString (lib.remove "-terminate" cfg.xserverArgs);
```

---

Also, I'm not the _biggest_ fan of using `toString` as an alternative to `concatStringsSep " "`. Yes it's probably more efficient, but imo it's less readable and could cause weird behaviour if a non-list item is ever supplied.

In this case do we actually want something like [`escapeShellArgs`](https://noogle.dev/f/lib/escapeShellArgs)? Or is that already handled by the `environment` option?
