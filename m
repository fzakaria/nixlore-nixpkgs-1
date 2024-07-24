From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: pin scons to python311
Date: Wed, 24 Jul 2024 21:46:30 +0000
Message-ID: <325961.rc1690492978@nixpkgs.nixlore.dev>
In-Reply-To: <325961.rc1674386355@nixpkgs.nixlore.dev>
References: <325961@nixpkgs.nixlore.dev> <325961.rc1674386355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325961#discussion_r1690492978
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -33,7 +33,7 @@ with lib;
>  }:
>  
>  let
> -  scons = buildPackages.scons;
> +  scons = buildPackages.scons.override{ python3 = python311; };

I don't think this comment is correct. This PR seems to fix the build problem as is.
