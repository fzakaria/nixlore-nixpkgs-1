From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Thu, 03 Jul 2025 15:41:19 +0000
Message-ID: <422093.rc2183123338@nixpkgs.nixlore.dev>
In-Reply-To: <422093.rc2182891180@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.rc2182891180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r2183123338
X-GitHub-Login: M0ustach3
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

True, not useful at all, removed
