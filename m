From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: Use `finalAttrs` for recursive fixpoint
Date: Fri, 20 Sep 2024 00:06:39 +0000
Message-ID: <343106.rc1767735381@nixpkgs.nixlore.dev>
In-Reply-To: <343106.patch.f373abe60b11@nixpkgs.nixlore.dev>
References: <343106@nixpkgs.nixlore.dev> <343106.patch.f373abe60b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343106#discussion_r1767735381
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -23,20 +23,20 @@ let
> [...]
>  
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ jre ];
>  
>    unpackPhase = ''
> -    tar xfz ${src}
> +    tar xfz ${finalAttrs.src}
>    '';

`unpackPhase` shouldn't be needed.
