From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Tue, 03 Sep 2024 01:36:16 +0000
Message-ID: <338579.rc1741333349@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741327909@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741327909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741333349
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -70,30 +238,30 @@ in
> [...]
>        group = mkOption {
>          type = types.str;
> -        default = "nogroup";
> +        default = "syncplay";
>          description = ''
>            Group to use when running Syncplay.
>          '';
>        };

Yes, it will. Usually you’d only want to make a persistent user if there’s a very large tree of persistent state (since systemd may have to `chown` it at runtime), or if there’s a compelling reason to want to have a specific existing user/group own the resources (e.g., for sharing). So I suspect option 1 is the way to go here.
