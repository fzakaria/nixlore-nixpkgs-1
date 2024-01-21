From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: document the default working directory
Date: Sun, 21 Jan 2024 11:52:32 +0000
Message-ID: <281681.rc1460829032@nixpkgs.nixlore.dev>
In-Reply-To: <281681.rc1457189084@nixpkgs.nixlore.dev>
References: <281681@nixpkgs.nixlore.dev> <281681.rc1457189084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281681#discussion_r1460829032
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
> +      pkgs.writeShellScript "cage-program" \'\'
> +        cd /home/${user}
> +        exec ${pkgs.xterm}/bin/xterm

Yup that's right, build fails unless this is also escaped.
