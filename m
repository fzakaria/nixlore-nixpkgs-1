From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Mon, 22 Jan 2024 23:10:16 +0000
Message-ID: <282795.rc1462533793@nixpkgs.nixlore.dev>
In-Reply-To: <282795.patch.ae6c49ab3f41@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev> <282795.patch.ae6c49ab3f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#discussion_r1462533793
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mediamtx.nix b/nixos/tests/mediamtx.nix
> @@ -23,6 +23,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
>            DynamicUser = true;
>            Restart = "on-failure";
>            RestartSec = "1s";
> +          # restart service without going through failed/inactive state that confuses wait_for_unit
> +          RestartMode = "direct";

I'm curious why it seems to be expected that this service will need to restart, but I suppose it was already like that.
