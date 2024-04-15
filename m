From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slock: add .package option (for those wishing to override it)
Date: Mon, 15 Apr 2024 05:26:35 +0000
Message-ID: <303990.rc1565194986@nixpkgs.nixlore.dev>
In-Reply-To: <303990.rc1565108666@nixpkgs.nixlore.dev>
References: <303990@nixpkgs.nixlore.dev> <303990.rc1565108666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303990#discussion_r1565194986
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/slock.nix b/nixos/modules/programs/slock.nix
> @@ -16,16 +16,17 @@ in
> [...]
> -    environment.systemPackages = [ pkgs.slock ];
> +    environment.systemPackages = [ cfg.package ];
>      security.wrappers.slock =
>        { setuid = true;
>          owner = "root";
>          group = "root";
> -        source = "${pkgs.slock.out}/bin/slock";
> +        source = lib.getExe cfg.package;

Slock does have `meta.mainProgram`, but only in unstable, it hasn't been backported to 23.11. Should we backport it (so that this commit could be backported as well) or just wait until the 24.05 release?
