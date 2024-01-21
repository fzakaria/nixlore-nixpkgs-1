From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: document the default working directory
Date: Sun, 21 Jan 2024 18:51:02 +0000
Message-ID: <281681.rc1461054127@nixpkgs.nixlore.dev>
In-Reply-To: <281681.rc1461044449@nixpkgs.nixlore.dev>
References: <281681@nixpkgs.nixlore.dev> <281681.rc1461044449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281681#discussion_r1461054127
X-GitHub-Login: thenbe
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

I'd also prefer a solution where it'd be solved outright instead of documenting a workaround in an example and hope that users read the docs.

One thing I'm not sure about when using `WorkingDirectory="~"`, is what happens if no value is passed to `services.cage.user`? Will a home directory be created automatically for the default user ([`demo`](https://github.com/thenbe/nixpkgs/blob/fa67dc68064582b7777f6c60c0acd8b819a067ba/nixos/modules/services/wayland/cage.nix#L12))?
