From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: add Metal support
Date: Fri, 16 Feb 2024 23:46:52 +0000
Message-ID: <286053.rc1493080994@nixpkgs.nixlore.dev>
In-Reply-To: <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
References: <286053@nixpkgs.nixlore.dev> <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286053#discussion_r1493080994
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
> @@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
>      [ "-DNO_TUTORIALS=1"
>        "-DNO_REGRESSION=1"
>        "-DNO_EXAMPLES=1"
> -      "-DNO_METAL=1" # don’t have metal in apple sdk

Let's maybe make this explicit as the other options, `(cmakeBool "NO_METAL" (!stdenv.isDarwin))`
