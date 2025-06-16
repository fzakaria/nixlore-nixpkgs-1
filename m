From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i3: fix i3lock default enable-ing
Date: Mon, 16 Jun 2025 10:58:06 +0000
Message-ID: <417193.rc2149665785@nixpkgs.nixlore.dev>
In-Reply-To: <417193.patch.e82c7e5b8350@nixpkgs.nixlore.dev>
References: <417193@nixpkgs.nixlore.dev> <417193.patch.e82c7e5b8350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417193#discussion_r2149665785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
> @@ -52,13 +52,12 @@ in
> [...]
> -        i3lock
>        ];
>        defaultText = literalExpression ''
>          with pkgs; [
>            dmenu
>            i3status
> -          i3lock
> +          # i3lock also gets enabled by default via programs.i3lock.enable

We should remove that line entirely as it is misleading
