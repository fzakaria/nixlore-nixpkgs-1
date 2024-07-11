From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Init deno language support
Date: Thu, 11 Jul 2024 08:02:16 +0000
Message-ID: <326003.rc1673583475@nixpkgs.nixlore.dev>
In-Reply-To: <326003.patch.39816c719637@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev> <326003.patch.39816c719637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003#discussion_r1673583475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/buildDenoApplication.nix b/pkgs/build-support/deno/buildDenoApplication.nix
> @@ -0,0 +1,474 @@
> [...]
> +      inherit
> +        src
> +        srcs
> +        sourceRoot
> +        prePatch
> +        patches
> +        postPatch
> +        ;

It might be possible to reduce this noise by using `builtins.intersectAttrs (builtins.functionArgs fetchDenoDeps) args` somewhere futher down.
