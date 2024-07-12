From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.jdk8: mark broken for musl
Date: Fri, 12 Jul 2024 17:35:47 +0000
Message-ID: <281621.rc1676242115@nixpkgs.nixlore.dev>
In-Reply-To: <281621.rc1675958672@nixpkgs.nixlore.dev>
References: <281621@nixpkgs.nixlore.dev> <281621.rc1675958672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281621#discussion_r1676242115
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -215,6 +215,10 @@ let
>        maintainers = with maintainers; [ edwtjo ];
>        platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
>        mainProgram = "java";
> +      # Broken for musl at 2024-01-17. Tracking issue:
> +      # https://github.com/NixOS/nixpkgs/issues/281618
> +      # error: ‘isnanf’ was not declared in this scope
> +      broken = stdenv.hostPlatform.isMusl;

OK then.

We can do a spintable later.
