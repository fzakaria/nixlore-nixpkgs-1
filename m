From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 18 May 2024 14:47:04 +0000
Message-ID: <294504.rc1605800850@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1605800850
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -54,10 +61,29 @@ let
> [...]
> +      disallowedRequisites = [
> +        stdenv'.cc
> +      ] ++ lib.optionals jitSupport [
> +        llvmPackages.llvm.out
> +        llvmPackages.llvm.dev
> +      ];
> +    };
> +    outputChecks.lib = {

Doesn't this have the downside of not being applied for all outputs?
AFAIU -dev is also not supposed to depend on stdenv'.cc, but this isn't checked anymore?
