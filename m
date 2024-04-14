From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slock: add .package option (for those wishing to override it)
Date: Sun, 14 Apr 2024 15:21:25 +0000
Message-ID: <303990.rc1564773447@nixpkgs.nixlore.dev>
In-Reply-To: <303990.patch.a5cedfaffa62@nixpkgs.nixlore.dev>
References: <303990@nixpkgs.nixlore.dev> <303990.patch.a5cedfaffa62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303990#discussion_r1564773447
X-GitHub-Login: isabelroses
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
> +        source = "${cfg.package.out}/bin/slock";

Might be worth using `lib.getExe` here.
```suggestion
        source = "${lib.getExe cfg.package.out}";
```
