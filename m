From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Tue, 09 Jan 2024 22:10:39 +0000
Message-ID: <277221.rc1446674312@nixpkgs.nixlore.dev>
In-Reply-To: <277221.rc1446624014@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.rc1446624014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1446674312
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -17,8 +17,6 @@ let
>      || xserverCfg.desktopManager.plasma5.enable
>      || xserverCfg.desktopManager.deepin.enable then
>        "qt"
> -    else if xserverCfg.desktopManager.xfce.enable then
> -      "gtk2"

> What's the reason to drop this rule? I don't think xfce4 users want a terminal based pinentry, or do they?

They might, xfce users use ttys or go into a non-graphical environment from time to time.
