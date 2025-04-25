From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gancio: fix cli not passing all args
Date: Fri, 25 Apr 2025 10:22:17 +0000
Message-ID: <401581.rc2059976996@nixpkgs.nixlore.dev>
In-Reply-To: <401581.patch.95afdf2b4971@nixpkgs.nixlore.dev>
References: <401581@nixpkgs.nixlore.dev> <401581.patch.95afdf2b4971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401581#discussion_r2059976996
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -174,7 +174,7 @@ in
>          if [[ "$USER" != ${cfg.user} ]]; then
>            sudo="exec /run/wrappers/bin/sudo -u ${cfg.user}"
>          fi
> -        $sudo ${lib.getExe cfg.package} ''${1:--help}
> +        $sudo ${lib.getExe cfg.package} ''${@:--help}

Should this be quoted so that options that contain space are properly forwarded?
```suggestion
        $sudo ${lib.getExe cfg.package} "''${@:--help}"
```
