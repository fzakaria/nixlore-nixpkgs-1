From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 17:15:15 +0000
Message-ID: <376988.rc1941581368@nixpkgs.nixlore.dev>
In-Reply-To: <376988.rc1938461613@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.rc1938461613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941581368
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -416,6 +404,18 @@ in
>              ${lib.concatMapStringsSep "\n" (file: "  - ${file}") opt.config.files}
>            '';
>          }
> +        {
> +          assertion =
> +            (opt.hostPlatform.isDefined -> builtins.isAttrs cfg.buildPlatform -> !(cfg.buildPlatform ? parsed))


> > `cfg.buildPlatform` must always be attrs.
>
> it sets `nixpkgs.buildPlatform` to different strings, too.

It could be _defined_ as a string, but previously the `apply` function would always coerce the final value into attrs.
