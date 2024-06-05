From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Wed, 05 Jun 2024 11:55:46 +0000
Message-ID: <306616.rc1627615873@nixpkgs.nixlore.dev>
In-Reply-To: <306616.patch.3c4938ddd2e3@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.patch.3c4938ddd2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1627615873
X-GitHub-Login: Infinidoge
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

These should be kept, as they are used for marking the version. 
From [The Temurin build wiki, about versions in build configuration](https://github.com/adoptium/temurin-build/wiki/A-Conversation-about-versions-and-setting-them-in-build-configuration):
> But when you build something that is fit for others to consume, you will still want to provide a build number with --with-build-number, use -with-version-pre="" if you want to say it is an actual release (use e.g. "ea", or just leave blank to make it "internal" otherwise), and in addition set --with-version-opt to control that thing that defaults to "adhoc.$USERNAME.$basedirname".
