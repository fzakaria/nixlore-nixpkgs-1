From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 03 May 2025 15:38:23 +0000
Message-ID: <403645.rc2072416724@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2072408795@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2072408795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2072416724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -718,12 +718,23 @@ in
> [...]
>      systemd.services.postgresql = {
>        description = "PostgreSQL Server";
>  
> -      wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>  
> +      # To trigger the .target also on "systemctl start postgresql".
> +      bindsTo = [ "postgresql.target" ];

Apparently it does not, but instead fixes some of the nixosTests failing in a weird way :D.
