From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: document the default working directory
Date: Sun, 21 Jan 2024 18:57:14 +0000
Message-ID: <281681.rc1461057446@nixpkgs.nixlore.dev>
In-Reply-To: <281681.rc1461044449@nixpkgs.nixlore.dev>
References: <281681@nixpkgs.nixlore.dev> <281681.rc1461044449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281681#discussion_r1461057446
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -36,8 +36,18 @@ in {
>      type = types.path;
>      default = "${pkgs.xterm}/bin/xterm";
>      defaultText = literalExpression ''"''${pkgs.xterm}/bin/xterm"'';
> +    example = literalExpression ''
> +      pkgs.writeShellScript "cage-program" '''
> +        cd /home/''${user}

From `man systemd.exec`:

> the specified user and group must have been created statically in the user database no later than the moment the service is started ... If the user does not exist by then program invocation will fail.
