From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 29 Jan 2024 18:06:55 +0000
Message-ID: <280592.rc1469999819@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452753743@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452753743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1469999819
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -152,19 +152,30 @@ rec {
>      , meta ? { }
>      , allowSubstitutes ? false
>      , preferLocalBuild ? true
> -    }:
> +    , ...
> +    }@args:

OK, though I suspect this will cause breakage with callers and confusion around arguments like `meta` and `checkPhase` which are also `stdenv.mkDerivation` arguments.
