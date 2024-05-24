From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Fri, 24 May 2024 13:53:24 +0000
Message-ID: <309969.rc1613524854@nixpkgs.nixlore.dev>
In-Reply-To: <309969.patch.c5a54c2d6b19@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev> <309969.patch.c5a54c2d6b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#discussion_r1613524854
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -68,6 +68,8 @@ in
>        serviceConfig = {
>          DynamicUser = true;
>          User = "mealie";
> +        # Allow mealie to write to the data directory.
> +        ReadWritePaths=[ environment.DATA_DIR ];

I would add a conditional to enable this only when DATA_DIR != "/var/lib/mealie". I would also disable the StateDirectory when this is the case too.
