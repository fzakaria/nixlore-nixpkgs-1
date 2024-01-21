From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: document the default working directory
Date: Sun, 21 Jan 2024 21:15:32 +0000
Message-ID: <281681.rc1461132589@nixpkgs.nixlore.dev>
In-Reply-To: <281681.rc1461044449@nixpkgs.nixlore.dev>
References: <281681@nixpkgs.nixlore.dev> <281681.rc1461044449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281681#discussion_r1461132589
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

> One thing I'm not sure about when using WorkingDirectory="~", is what happens if no value is passed to services.cage.user?

If users do not set `services.cage.user`, then it defaults to `demo`.  Note that the systemd service [runs as that user][1].  So if user `demo` does not exist, the systemd service fails.  In this case, we do not need to consider whether the home directory of user `demo` exists or not.

One thing worth noting is that you do not want `cage` to write things to the [default home directory][2] (`/var/empty`) of system users, which means you should set `users.users.<name>.createHome = true` and `users.users.<name>.home=/path/to/its/home` when creating a user for `services.cage.user`.

***

Instead of home directory of user `services.cage.user` which isn't semantically right and may not exist, it is better to
1. set `StateDirectory=cage` to make sure it exist
2. and either `cd` to that directory or set `WorkingDirectory` to that directory.

> Perhaps we can document the behavior with this PR, then open a separate PR to address the underlying issue

Sounds good.

[1]: https://github.com/thenbe/nixpkgs/blob/fa67dc68064582b7777f6c60c0acd8b819a067ba/nixos/modules/services/wayland/cage.nix#L81
[2]: https://github.com/thenbe/nixpkgs/blob/fa67dc68064582b7777f6c60c0acd8b819a067ba/nixos/modules/config/users-groups.nix#L129
