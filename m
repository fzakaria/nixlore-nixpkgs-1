From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: add option defaultEditor to automatically set $EDITOR
Date: Sun, 28 Jul 2024 11:04:06 +0000
Message-ID: <330325.rc1694222029@nixpkgs.nixlore.dev>
In-Reply-To: <330325.patch.fec4819fd37d@nixpkgs.nixlore.dev>
References: <330325@nixpkgs.nixlore.dev> <330325.patch.fec4819fd37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330325#discussion_r1694222029
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -42,6 +48,7 @@ in
>          include "${cfg.package}/share/nano/*.nanorc"
>          include "${cfg.package}/share/nano/extra/*.nanorc"
>        '') + cfg.nanorc;
> +      variables.EDITOR = lib.mkIf cfg.defaultEditor (lib.mkOverride 900 "nano");

Isn't `nano` already "the default"?
