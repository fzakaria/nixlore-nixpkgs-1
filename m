From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Tue, 17 Sep 2024 20:00:39 +0000
Message-ID: <342369.rc1763890551@nixpkgs.nixlore.dev>
In-Reply-To: <342369.patch.cd85a62bc257@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev> <342369.patch.cd85a62bc257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#discussion_r1763890551
X-GitHub-Login: Ma27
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

Is the `-flto` case not relevant anymore on Darwin? I'm afraid I don't follow.
