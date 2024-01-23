From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Tue, 23 Jan 2024 01:56:40 +0000
Message-ID: <282795.rc1462637755@nixpkgs.nixlore.dev>
In-Reply-To: <282795.rc1462533793@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev> <282795.rc1462533793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#discussion_r1462637755
X-GitHub-Login: lf-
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

It needs to restart because the rtsp stream broker in the middle doesn't have its sockets up immediately, so it will have a few false starts on connecting to the stream broker.

We could probably try harder, but shrug. This works.
