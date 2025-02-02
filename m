From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Sun, 02 Feb 2025 12:02:41 +0000
Message-ID: <376988.rc1938474993@nixpkgs.nixlore.dev>
In-Reply-To: <376988.rc1938461613@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.rc1938461613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1938474993
X-GitHub-Login: wolfgangwalther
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

Well, `nixos/modules/misc/nixpkgs/test.nix` says otherwise - it sets `nixpkgs.buildPlatform` to different strings, too.
