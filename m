From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/doc-support: Generalize library docs code
Date: Sat, 27 Apr 2024 14:36:33 +0000
Message-ID: <305847.rc1581840328@nixpkgs.nixlore.dev>
In-Reply-To: <305847.rc1579431392@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev> <305847.rc1579431392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847#discussion_r1581840328
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -5,8 +5,12 @@ let
> [...]
>  
> -  lib-docs = import ./doc-support/lib-function-docs.nix {
> +  lib-docs = import ./doc-support/generate-function-docs.nix {
>      inherit pkgs nixpkgs;
> +    library = pkgs.lib;
> +    src = ../lib;
> +    name = "nixpkgs-lib-docs";
> +    prefix = "lib";

Both solutions are valid, and I don't have a preference.
Requiring the `.` to be specified on the command line is more of a breaking change, but the implementation is slightly simpler.
