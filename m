From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 10 May 2025 07:29:27 +0000
Message-ID: <403645.rc2082995445@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2072408795@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2072408795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2082995445
X-GitHub-Login: Ma27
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

I must confess, I tried to be smarter than I am on this.
BindsTo only propagates its action (e.g. start/restart/stop) to the listed units within the same transaction.
However, it does not impose any ordering requirements.

It's just that I've seen the Requires/BindsTo+After combination too often that I snapped on this. Sorry :see_no_evil:
