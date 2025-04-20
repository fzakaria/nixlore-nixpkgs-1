From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: openvpn: servers: authUserPass: allow to be a path
Date: Sun, 20 Apr 2025 05:40:37 +0000
Message-ID: <395982.rc2051640654@nixpkgs.nixlore.dev>
In-Reply-To: <395982.patch.5f33d95144f8@nixpkgs.nixlore.dev>
References: <395982@nixpkgs.nixlore.dev> <395982.patch.5f33d95144f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395982#discussion_r2051640654
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -53,11 +53,15 @@ let
> [...]
>            cfg.down != "" || cfg.updateResolvConf
>          ) "down ${pkgs.writeShellScript "openvpn-${name}-down" downScript}"}
> -        ${optionalString (cfg.authUserPass != null)
> -          "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
> -            ${cfg.authUserPass.username}
> -            ${cfg.authUserPass.password}
> -          ''}"
> +        ${lib.optionalString (cfg.authUserPass != null) (

You can drop the lib here and below since there's (sadly) a with lib at the top. (In newer PRs, we'd just import what we need from lib). But this is not a merge blocker.
