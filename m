From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Sat, 18 Nov 2023 19:38:40 +0000
Message-ID: <262133.rc1398261112@nixpkgs.nixlore.dev>
In-Reply-To: <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1398261112
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -1,33 +1,42 @@
> [...]
>  
> -      screenrc = mkOption {
> -        default = "";
> -        description = lib.mdDoc ''
> -          The contents of /etc/screenrc file.
> +      screenrc = lib.mkOption {
> +        type = with lib.types; nullOr lines;
> +        default = null;

Is null needed?
