From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: openvpn: servers: authUserPass: allow to be a path
Date: Sat, 19 Apr 2025 13:12:53 +0000
Message-ID: <395982.rc2051473394@nixpkgs.nixlore.dev>
In-Reply-To: <395982.patch.5f33d95144f8@nixpkgs.nixlore.dev>
References: <395982@nixpkgs.nixlore.dev> <395982.patch.5f33d95144f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395982#discussion_r2051473394
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -53,11 +53,15 @@ let
> [...]
>          ) "down ${pkgs.writeShellScript "openvpn-${name}-down" downScript}"}
> -        ${optionalString (cfg.authUserPass != null)
> -          "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
> -            ${cfg.authUserPass.username}
> -            ${cfg.authUserPass.password}
> -          ''}"
> +        ${lib.optionalString (cfg.authUserPass != null) (
> +          if lib.isAttrs cfg.authUserPass then

`else` is now expected to be a string (absolute file path) to be included verbatim in the generated config. I mention this because I'm not sure if I should have instead extracted `authUserPassType` and called `authUserPassType.check` instead of `isAttrs`, but I think the usage is simple enough that the latter is fine for the foreseeable future. I welcome opinions.
