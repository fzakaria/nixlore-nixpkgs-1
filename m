From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 22 Jan 2024 17:22:03 +0000
Message-ID: <280592.rc1462177915@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452753743@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452753743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1462177915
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

`writeTextFile` passes all of its arguments to `runCommandWith` as `derivationArgs`. I don't think this makes sense unless you also support renaming `writeTextFile`'s `checkPhase` argument to `derivationArgs.checkPhase`.

In the sense that `writeShellApplication` wraps `writeTextFile` and `writeTextFile` wraps `runCommand`, this is just extending the existing behavior to forward arbitrary arguments in addition to the explicitly blessed ones.
