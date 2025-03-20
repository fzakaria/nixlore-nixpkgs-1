From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysusers: respect per user `.enable`
Date: Thu, 20 Mar 2025 20:14:14 +0000
Message-ID: <388551.rc2006382415@nixpkgs.nixlore.dev>
In-Reply-To: <388551.patch.2c836c505458@nixpkgs.nixlore.dev>
References: <388551@nixpkgs.nixlore.dev> <388551.patch.2c836c505458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388551#discussion_r2006382415
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
> @@ -89,7 +89,7 @@ in
>          }
>        ]
>        ++ (lib.mapAttrsToList (username: opts: {
> -        assertion = !opts.isNormalUser;
> +        assertion = opts.enable && !opts.isNormalUser;

`&&` means that *any* user with `enable = false;` will trip this assertion. i.e. `{ enable = false; isSystemUser = true; }` trips it. It should be the implication operator instead.
```suggestion
        assertion = opts.enable -> !opts.isNormalUser;
```
