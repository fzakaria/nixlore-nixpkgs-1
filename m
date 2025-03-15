From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Sat, 15 Mar 2025 02:15:39 +0000
Message-ID: <375212.rc1996509832@nixpkgs.nixlore.dev>
In-Reply-To: <375212.rc1996342164@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev> <375212.rc1996342164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#discussion_r1996509832
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -67,6 +70,7 @@ let
>      passthru = {
>        jre = result;
>        home = result;
> +      bundle = "${result}/Library/Java/JavaVirtualMachines/${name-prefix}-${lib.versions.major finalAttrs.version}.jdk";

I included it in this PR because I was also the one to introduce the usage of `finalAttrs` in the first place, but I did separate it out into its own commit. I'm happy to squash it into the previous commit or discard it entirely if you'd prefer
