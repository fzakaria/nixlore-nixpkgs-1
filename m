From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netclient: add network-online dependency to get rid of warning
Date: Tue, 28 Jan 2025 22:54:19 +0000
Message-ID: <371276.rc1932971974@nixpkgs.nixlore.dev>
In-Reply-To: <371276.patch.391398af520e@nixpkgs.nixlore.dev>
References: <371276@nixpkgs.nixlore.dev> <371276.patch.391398af520e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371276#discussion_r1932971974
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
> @@ -18,6 +18,7 @@ in
>    config = lib.mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ];
>      systemd.services.netclient = {
> +      wants = [ "network-online.target" ];

Since we already have `wantedBy = [ "multi-user.target" ]` and `after = [ "network-online.target" ]`, what does this change actually do?
