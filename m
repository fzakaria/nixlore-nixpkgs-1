From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Tue, 09 Jan 2024 21:22:47 +0000
Message-ID: <277221.rc1446627530@nixpkgs.nixlore.dev>
In-Reply-To: <277221.rc1446624014@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.rc1446624014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1446627530
X-GitHub-Login: roberth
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

Taking a step back, it seems that this is more of a task for the individual desktop environment modules, to add the right pinentry flavor to `PATH` when initializing their session. That way it works right even if you have multiple installed desktop environments.
Also it solves the architectural flaw of having to enumerate all desktop environments here.
That doesn't have to be solved in this PR, but seems to make like a good next step.
