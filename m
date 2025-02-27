From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Thu, 27 Feb 2025 20:47:13 +0000
Message-ID: <367496.rc1974316113@nixpkgs.nixlore.dev>
In-Reply-To: <367496.rc1932505966@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.rc1932505966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1974316113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -32,11 +32,22 @@ let
> [...]
> -    exec ${cfg.package}/bin/paperless-ngx "$@"
> +
> +    cd '${cfg.dataDir}'
> +    sudo=exec
> +    if [[ "$USER" != ${cfg.user} ]]; then
> +      ${
> +        if config.security.sudo.enable then
> +          "sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} -E'"

We hardcode this path in many places already. Also the 2nd substitution is a bit useless as we have sudo already in path there.
