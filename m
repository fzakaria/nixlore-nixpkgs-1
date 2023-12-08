From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add missing dependency for syslog alarms
Date: Fri, 08 Dec 2023 22:03:53 +0000
Message-ID: <272714.rc1421062498@nixpkgs.nixlore.dev>
In-Reply-To: <272714.patch.3f50868d1040@nixpkgs.nixlore.dev>
References: <272714@nixpkgs.nixlore.dev> <272714.patch.3f50868d1040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272714#discussion_r1421062498
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -205,7 +205,7 @@ in {
>        description = "Real time performance monitoring";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      path = (with pkgs; [ curl gawk iproute2 which procps bash ])
> +      path = (with pkgs; [ curl gawk iproute2 which procps bash util-linux ])

Please add a comment to explain what it is used for, e.g. `logger`.
