From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-bin: init at 22, update sources
Date: Thu, 30 May 2024 10:09:44 +0000
Message-ID: <314377.rc1620412518@nixpkgs.nixlore.dev>
In-Reply-To: <314377.rc1615263048@nixpkgs.nixlore.dev>
References: <314377@nixpkgs.nixlore.dev> <314377.rc1615263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314377#discussion_r1620412518
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -227,7 +227,7 @@ in {
>        ../development/compilers/openjdk/22.nix
>        ../development/compilers/zulu/22.nix
>        {
> -        openjdk22-bootstrap = temurin-bin.jdk-21;
> +        openjdk22-bootstrap = temurin-bin.jdk-22;

If the concern is to keep it consistent, then we should use `N-1` everywhere. Using the same version introduces a cyclic dependency. Also, it makes sense to follow the recommendation from OpenJDK build docs.
