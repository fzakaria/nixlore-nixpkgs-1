From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] splice.nix: inherit from lib
Date: Tue, 10 Sep 2024 18:16:09 +0000
Message-ID: <341067.rc1752481406@nixpkgs.nixlore.dev>
In-Reply-To: <341067.rc1752466481@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev> <341067.rc1752466481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067#discussion_r1752481406
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -102,7 +116,7 @@ let
>      , pkgsHostTarget
>      , pkgsTargetTarget
>      } @ args:
> -    if actuallySplice then spliceReal args else pkgsHostTarget;
> +    if true then spliceReal args else pkgsHostTarget;

It's so ofborg uses the splicing path, might not be enough of a test though so after this eval is done I'll do `in (checked pkgs).pkgsCross.aarch64-multiplatform` in `pkgs/top-level/default.nix`
