From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Tue, 17 Sep 2024 20:11:07 +0000
Message-ID: <342369.rc1763928909@nixpkgs.nixlore.dev>
In-Reply-To: <342369.rc1763890551@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev> <342369.rc1763890551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#discussion_r1763928909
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

`-flto` is still very relevant and still used, but we don't need to replace darwin's `stdenv` anymore, to make use of it.

Darwin already builds with clang by default. Maybe the condition would be clearer if we wrote it like this instead?

```suggestion
      if jitSupport && !stdenv.cc.bintools.isLLVM then
```

(I'll need to test that first)
