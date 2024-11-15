From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: add package option
Date: Fri, 15 Nov 2024 08:21:25 +0000
Message-ID: <355985.rc1843365993@nixpkgs.nixlore.dev>
In-Reply-To: <355985.patch.697fa78c9a24@nixpkgs.nixlore.dev>
References: <355985@nixpkgs.nixlore.dev> <355985.patch.697fa78c9a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355985#discussion_r1843365993
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -100,12 +102,12 @@ in
>          serviceConfig = {
>            User = cfg.user;
>            Group = cfg.group;
> -          ExecStart = "${pkgs.shairport-sync}/bin/shairport-sync ${cfg.arguments}";
> +          ExecStart = "${cfg.package}/bin/shairport-sync ${cfg.arguments}";

Using lib.getExe is preferred to using /bin
```suggestion
          ExecStart = "${lib.getExe cfg.package} ${cfg.arguments}";
```
