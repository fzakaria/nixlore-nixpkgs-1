From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:13:57 +0000
Message-ID: <374302.rc2091893663@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091893663
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +            enableBudgie = builtins.elemAt args 1;
> +            enableValapanel = false;
> +            enableMate = builtins.elemAt args 2;
> +            enableJayatana = builtins.elemAt args 3;
> +          };
> +        })
> +      );
> +  };

If we split the `registrar`, `jayatana`, `appmenu-glib-translator` and `appmenu-gtk-module` out into separate packages, then building this package with all of these disabled should produce an empty package.

I think it should make sense to do that, and then add `assert lib.assertMsg (lib.count lib.id [ enableXfce enableBudgie enableValapanel enableMate ] == 1) "Must select a single  panel implementation";` to avoid this combinatorial explosion.
