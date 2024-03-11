From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.96 -> 0.97
Date: Mon, 11 Mar 2024 22:57:01 +0000
Message-ID: <295048.rc1520518469@nixpkgs.nixlore.dev>
In-Reply-To: <295048.rc1520298378@nixpkgs.nixlore.dev>
References: <295048@nixpkgs.nixlore.dev> <295048.rc1520298378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295048#discussion_r1520518469
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -49,12 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installCheckPhase = ''
>      runHook preInstallCheck
> -    test "$($out/bin/got --version)" = "${finalAttrs.pname} ${finalAttrs.version}"
> +    test "$($out/bin/got --version)" = "got ${finalAttrs.version}"

1. Usually custom `installCheckPhase` is somewhat discouraged, since it is meant for running the upstream testsuite (e.g. [Zig has a test directory](https://github.com/ziglang/zig/tree/master/test)). More details in the [stdenv manual](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#the-installcheck-phase-ssec-installcheck-phase).

1. As the link above says, custom tests are better reserved to `passthru.tests`. 
  
   Indeed they are way more flexible since 
   1. they can rely on the entire Nix/Nixpkgs functionality, and 
   1. they run outside the build environment of the package, simulating a new installation.  

   As an example, I cite mine:  

   1. one of the elvish tests runs an elvish shell script,
   1. one of the live555 tests tries to build vlc (since vlc needs live555 libraries to be built, it is a nice test to have). 

1. `testers.testVersion` is in the manual and shows some examples: https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
