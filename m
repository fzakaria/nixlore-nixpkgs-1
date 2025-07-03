From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Thu, 03 Jul 2025 14:06:40 +0000
Message-ID: <422093.rc2182891180@nixpkgs.nixlore.dev>
In-Reply-To: <422093.patch.b6c31d7045fd@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.patch.b6c31d7045fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r2182891180
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
> @@ -0,0 +1,183 @@
> [...]
> +      systemd.services.backrest = {
> +        description = "Backrest is a web-accessible backup solution built on top of restic.";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network-online.target" ];
> +        wants = [ "network-online.target" ];
> +        environment = {
> +          LC_ALL = "C";
> +          LANG = "C";

1. Why do you set it to a specific locale? 
2. Why C and not C.UTF-8?
