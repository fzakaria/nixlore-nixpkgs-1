From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Tue, 17 Dec 2024 17:42:43 +0000
Message-ID: <360844.rc1888956214@nixpkgs.nixlore.dev>
In-Reply-To: <360844.patch.4b21c0c436e5@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev> <360844.patch.4b21c0c436e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#discussion_r1888956214
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
> @@ -31,10 +31,10 @@ in
>        serviceConfig = {
>          Type = "exec";
>          StateDirectory = "jellyseerr";
> -        WorkingDirectory = "${cfg.package}/libexec/jellyseerr/deps/jellyseerr";
> +        WorkingDirectory = "${cfg.package}/share/dist";
>          DynamicUser = true;
>          ExecStart = lib.getExe cfg.package;
> -        BindPaths = [ "/var/lib/jellyseerr/:${cfg.package}/libexec/jellyseerr/deps/jellyseerr/config/" ];

We could use the `CONFIG_DIRECTORY` environmental variable to accomplish the same, so we don't have to make a bind mount. I'm doing that [here](https://github.com/nix-community/NixNG/pull/53/files#diff-1cf904d1b5b8445ae17d69d2ec5a6fd402a175aef8fe4aff264fbb5e603282fbR45) as well.
