From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Wed, 05 Jun 2024 21:34:30 +0000
Message-ID: <306616.rc1628468866@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1627615873@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1627615873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1628468866
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
> @@ -144,9 +148,7 @@ let
>      # https://openjdk.org/groups/build/doc/building.html
>      configureFlags = [
>        "--with-boot-jdk=${openjdk-bootstrap.home}"
> -      "--with-version-build=${version.build}"
> -      "--with-version-opt=nixos"
> -      "--with-version-pre="

I replaced it with `--with-version-string=${version}`, where the `version` value is the git tag.
Notice that `--with-version-XX=` overwrites the value set by `--with-version-string`.

Currently `java --version` returns:
```
openjdk 22-ga 2024-03-19
OpenJDK Runtime Environment (build 22-ga)
OpenJDK 64-Bit Server VM (build 22-ga, mixed mode, sharing)
```

If we add those 2 flags again (`version-opt` and `version-pre`) the output becomes::
```
openjdk 22 2024-03-19
OpenJDK Runtime Environment (build 22+-nixos)
OpenJDK 64-Bit Server VM (build 22+-nixos, mixed mode, sharing)
```

In my opinion, the first one makes the JDK version much clearer.

Looking at the link you posted, seems that what we should use is `--with-vendor-version-string` , but that option isn't mentioned here: https://openjdk.org/groups/build/doc/building.html
