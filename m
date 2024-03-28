From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Thu, 28 Mar 2024 15:49:30 +0000
Message-ID: <298149.rc1543204606@nixpkgs.nixlore.dev>
In-Reply-To: <298149.rc1536848464@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.rc1536848464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1543204606
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, jre

I still prefer `jdk`, since Java 9, Java no longer ships a separate JRE package, and `jre` is just an alias.

About `jre_minimal`, my opinion is that it makes a lot of sense when you deploy your application, build a container, etc, but not as a dependency of a derivation on nixpkgs.
