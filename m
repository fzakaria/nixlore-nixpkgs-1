From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Tue, 17 Sep 2024 20:16:42 +0000
Message-ID: <342369.rc1763951687@nixpkgs.nixlore.dev>
In-Reply-To: <342369.rc1763890551@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev> <342369.rc1763890551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#discussion_r1763951687
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -47,7 +47,7 @@ let
>      pname = "postgresql";
>  
>      stdenv' =
> -      if jitSupport then
> +      if jitSupport && !stdenv.isDarwin then

I pushed a small change, which might be easier to understand: `if jitSupport && !stdenv.cc.isClang then`, i.e. "If we need jitSupport and don't have clang, yet, switch to clang".
