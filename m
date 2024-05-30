From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-bin: init at 22, update sources
Date: Thu, 30 May 2024 14:40:27 +0000
Message-ID: <314377.rc1620853973@nixpkgs.nixlore.dev>
In-Reply-To: <314377.rc1615263048@nixpkgs.nixlore.dev>
References: <314377@nixpkgs.nixlore.dev> <314377.rc1615263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314377#discussion_r1620853973
X-GitHub-Login: Infinidoge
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

I'm not sure how it introduces a cyclic dependency, because the binary package has no dependency on Java.

IMO LTS releases should definitely be built with the `N` version, because otherwise it introduces a dependency on a package that will be marked insecure. Non-LTS, either way works.

I don't really see the recommendation as an extremely compelling reason, because they note in the same paragraph that `N` is also acceptable, but that's just me.
