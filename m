From: "dubyatp" <dubyatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netclient: add network-online dependency to get rid of warning
Date: Wed, 29 Jan 2025 01:19:48 +0000
Message-ID: <371276.rc1933078108@nixpkgs.nixlore.dev>
In-Reply-To: <371276.rc1932971974@nixpkgs.nixlore.dev>
References: <371276@nixpkgs.nixlore.dev> <371276.rc1932971974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371276#discussion_r1933078108
X-GitHub-Login: dubyatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
> @@ -18,6 +18,7 @@ in
>    config = lib.mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ];
>      systemd.services.netclient = {
> +      wants = [ "network-online.target" ];

`network-online.target` needs to be a dependency for the service, otherwise any time `nixos-rebuild` is run, it produces a warning `warning: netclient.service is ordered after 'network-online.target' but doesn't depend on it`. 

Functionally, the module acts the same, but because of the change in https://github.com/NixOS/nixpkgs/pull/258680 that removes `network-online.target` from the dependencies for `multi-user.target`, the warning will keep getting produced. 

See https://github.com/NixOS/nixpkgs/pull/282795/ and https://github.com/tailscale/golink/pull/108 for examples of similar PRs
