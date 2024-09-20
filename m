From: "alexanderheldt" <alexanderheldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: Use `finalAttrs` for recursive fixpoint
Date: Fri, 20 Sep 2024 07:30:47 +0000
Message-ID: <343106.rc1768124661@nixpkgs.nixlore.dev>
In-Reply-To: <343106.rc1767735381@nixpkgs.nixlore.dev>
References: <343106@nixpkgs.nixlore.dev> <343106.rc1767735381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343106#discussion_r1768124661
X-GitHub-Login: alexanderheldt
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

You're right, the package was successfully installed without the explicit `unpackPhase`. I removed it in a force push.
