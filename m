From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oddjobd: enable dbus service to fix service startup
Date: Sun, 07 Apr 2024 18:30:10 +0000
Message-ID: <302195.rc1555026427@nixpkgs.nixlore.dev>
In-Reply-To: <302195.rc1555013956@nixpkgs.nixlore.dev>
References: <302195@nixpkgs.nixlore.dev> <302195.rc1555013956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302195#discussion_r1555026427
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/oddjobd.nix b/nixos/modules/programs/oddjobd.nix
> @@ -4,26 +4,28 @@ let
> [...]
>    config = lib.mkIf cfg.enable {
> -    systemd.packages = [ cfg.package ];
> -
>      systemd.services.oddjobd = {
> -      wantedBy = [ "multi-user.target"];
> -      after = [ "network.target"];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "syslog.target" "network.target" "dbus.service" ];

Fixed, thanks for review.
I didn't know that syslog.target was deprecated in SystemD
