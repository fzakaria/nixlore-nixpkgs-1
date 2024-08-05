From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: add option defaultEditor to automatically set $EDITOR
Date: Mon, 05 Aug 2024 16:19:56 +0000
Message-ID: <330325.rc1704363140@nixpkgs.nixlore.dev>
In-Reply-To: <330325.rc1694222029@nixpkgs.nixlore.dev>
References: <330325@nixpkgs.nixlore.dev> <330325.rc1694222029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330325#discussion_r1704363140
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -42,6 +48,7 @@ in
>          include "${cfg.package}/share/nano/*.nanorc"
>          include "${cfg.package}/share/nano/extra/*.nanorc"
>        '') + cfg.nanorc;
> +      variables.EDITOR = lib.mkIf cfg.defaultEditor (lib.mkOverride 900 "nano");

Fair: I think it still makes sense as a feature if you've changed the editor in the past, or just want peace-of-mind that your preferred editor can be set. It also makes nano's options more feature-complete compared to other editors. What do you think about just adding a note that it's the default to the option?
