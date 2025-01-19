From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gollum: make preStart conditional
Date: Sun, 19 Jan 2025 11:29:04 +0000
Message-ID: <374981.rc1921531844@nixpkgs.nixlore.dev>
In-Reply-To: <374981.patch.fc7723297f36@nixpkgs.nixlore.dev>
References: <374981@nixpkgs.nixlore.dev> <374981.patch.fc7723297f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374981#discussion_r1921531844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -165,7 +166,12 @@ in
>              ${cfg.stateDir}
>          '';
>        };
> -    };
> +    } // (lib.optionalAttrs cfg.init {

This should use lib.mkIf
