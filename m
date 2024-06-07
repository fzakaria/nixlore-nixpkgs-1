From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Fri, 07 Jun 2024 08:48:04 +0000
Message-ID: <306616.rc1630865426@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1627615873@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1627615873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1630865426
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

with `--with-vendor-version-string=${version}_nix-build`:

```
openjdk 22-ga 2024-03-19
OpenJDK Runtime Environment 22-ga_nix-build (build 22-ga)
OpenJDK 64-Bit Server VM 22-ga_nix-build (build 22-ga, mixed mode, sharing)
```

Probably it is a good idea to add `--with-vendor-version-string`. What value makes sense to you? I like `${version}_nix-build`, but I don't have a strong preference.

`vendor-version-string` is defined here:
https://github.com/openjdk/jdk/blob/6968770b1e918c74fc009e3562a827bb4acbe2d7/make/autoconf/jdk-version.m4#L488-L502

As a side note regarding the OpenJDK patches on nixpkgs, I think that some are not necessary for newer JDK versions. I'll open new PRs to remove them.
