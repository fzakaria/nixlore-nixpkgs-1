From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Thu, 26 Sep 2024 14:09:02 +0000
Message-ID: <344544.rc1777154329@nixpkgs.nixlore.dev>
In-Reply-To: <344544.rc1777125260@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.rc1777125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1777154329
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -93,7 +93,7 @@ let
>  
>      configureFlags = [
>        "--with-boot-jdk=${openjdk-bootstrap.home}"
> -      "--with-version-build=${version.build}"
> +      #"--with-version-build=${version.build}"

```
[emily@aarch64:~]$ /nix/store/clvf181s5bf5n413i8xwbila570rps8b-temurin-bin-23.0.0/bin/java -version
openjdk version "23" 2024-09-17
OpenJDK Runtime Environment Temurin-23+37 (build 23+37)
OpenJDK 64-Bit Server VM Temurin-23+37 (build 23+37, mixed mode, sharing)

[emily@aarch64:~]$ /nix/store/bz7ww04hzldya9g616xnl0qm60sxdnwy-openjdk-23-ga/bin/java -version
openjdk version "23-ga" 2024-09-17
OpenJDK Runtime Environment (nix) (build 23-ga)
OpenJDK 64-Bit Server VM (nix) (build 23-ga, mixed mode, sharing)

[emily@aarch64:~]$ nix run nixpkgs#temurin-bin-22 -- -version
openjdk version "22.0.1" 2024-04-16
OpenJDK Runtime Environment Temurin-22.0.1+8 (build 22.0.1+8)
OpenJDK 64-Bit Server VM Temurin-22.0.1+8 (build 22.0.1+8, mixed mode, sharing)

[emily@aarch64:~]$ nix run nixpkgs#openjdk22 -- -version
openjdk version "22.0.1-ga" 2024-04-16
OpenJDK Runtime Environment (nix) (build 22.0.1-ga)
OpenJDK 64-Bit Server VM (nix) (build 22.0.1-ga, mixed mode, sharing)

[emily@aarch64:~]$ /nix/store/dj422bn8lfrs8j8hbcl0w9bbcxvgaq54-temurin-bin-17.0.12/bin/java -version
openjdk version "17.0.12" 2024-07-16
OpenJDK Runtime Environment Temurin-17.0.12+7 (build 17.0.12+7)
OpenJDK 64-Bit Server VM Temurin-17.0.12+7 (build 17.0.12+7, mixed mode, sharing)

[emily@aarch64:~]$ /nix/store/z6lh9qmhhqk4hbraf49kxhwqa19ykycn-openjdk-17.0.12-ga/bin/java -version
openjdk version "17.0.12" 2024-07-16
OpenJDK Runtime Environment (build 17.0.12+0-nixos)
OpenJDK 64-Bit Server VM (build 17.0.12+0-nixos, mixed mode, sharing)

[emily@aarch64:~]$ nix run nixpkgs#openjdk17 -- -version
openjdk version "17.0.11" 2024-04-16
OpenJDK Runtime Environment (build 17.0.11+9-nixos)
OpenJDK 64-Bit Server VM (build 17.0.11+9-nixos, mixed mode, sharing)
```

🤷

https://github.com/openjdk/jdk17u/commit/833f65ecb304ce39061a957667ef39c318105489 is the tagged commit and is listed as belonging to `jdk-17.0.12+7` and `jdk-17.0.12-ga`. `-ga` was tagged after `+7` at the same revision. `jdk-17.0.12+0` doesn’t exist. So I guess this is wrong but not confusable for another tag and also the derivations don’t have a way to properly encode the version of these `-ga` versions because they conflate the `-ga` version tag with the build number?

If you have an idea of something better to do I can do it, but I’d personally prefer to deduplicate, unify, and improve all this logic in a separate PR, unless there’s an obvious way to make this better now.
