From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:10:11 +0000
Message-ID: <353158.rc1826594776@nixpkgs.nixlore.dev>
In-Reply-To: <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev> <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#discussion_r1826594776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -484,10 +485,18 @@ in
>  
>      services.postgresql.package = let
>          mkThrow = ver: throw "postgresql_${ver} was removed, please upgrade your postgresql version.";
> +        mkWarn = ver: warn ''
> +          The postgresql package is not pinned and selected automatically by
> +          `systemd.stateVersion`. Right now this is `pkgs.postgresql_${ver}`, the
> +          oldest postgresql version available and thus the next that will be
> +          removed when EOL.

Maybe mention in the next stable cycle but I like this very much otherwise!
