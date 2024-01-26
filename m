From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: fix UTF-8 encoding issue for JVM dependencies
Date: Fri, 26 Jan 2024 12:17:34 +0000
Message-ID: <283973.rc1467589529@nixpkgs.nixlore.dev>
In-Reply-To: <283973.rc1467550156@nixpkgs.nixlore.dev>
References: <283973@nixpkgs.nixlore.dev> <283973.rc1467550156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283973#discussion_r1467589529
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -16,14 +16,13 @@
> [...]
> -    "-J-Dsun.stderr.encoding=UTF-8"
>    ]
>    # Extra arguments to be passed to the native-image
>  , extraNativeImageBuildArgs ? [ ]
>    # XMX size of GraalVM during build
>  , graalvmXmx ? "-J-Xmx6g"
>  , meta ? { }
> +, LC_ALL ? "en_US.UTF-8"

```
 git diff
diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
index f0e73901c8db..d19eeb915914 100644
--- a/pkgs/build-support/build-graalvm-native-image/default.nix
+++ b/pkgs/build-support/build-graalvm-native-image/default.nix
@@ -22,7 +22,7 @@
   # XMX size of GraalVM during build
 , graalvmXmx ? "-J-Xmx6g"
 , meta ? { }
-, LC_ALL ? "en_US.UTF-8"
+, LC_ALL ? "C.UTF-8"
 , ...
 } @ args:
 

[nix-shell:~/.cache/nixpkgs-review/pr-283973/nixpkgs]$ nix-build -A babashka
/nix/store/hrp07d18wnfhb7kvd7w5hyni9mb2nmsm-babashka-1.3.188
```
