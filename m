From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: Improve toolchains test
Date: Fri, 04 Apr 2025 10:49:31 +0000
Message-ID: <395965.rc2028578745@nixpkgs.nixlore.dev>
In-Reply-To: <395965.patch.2d72e0e3ee5e@nixpkgs.nixlore.dev>
References: <395965@nixpkgs.nixlore.dev> <395965.patch.2d72e0e3ee5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395965#discussion_r2028578745
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -294,21 +293,17 @@ rec {
>                      nativeBuildInputs = [
>                        (gradle.override {
>                          javaToolchains = [
> -                          jdk11
> +                          # this version has to match what is configured in tests/toolchains/build.gradle

Would it be possible to snag the version from the toolchain and substitute it into `build.gradle` (using [`substituteAllInPlace`](https://nixos.org/manual/nixpkgs/unstable/#fun-substituteAllInPlace) perhaps) instead of this requirement?
