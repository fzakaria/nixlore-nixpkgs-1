From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 15 Jan 2024 21:29:36 +0000
Message-ID: <280592.rc1452753743@nixpkgs.nixlore.dev>
In-Reply-To: <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1452753743
X-GitHub-Login: infinisil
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

`runCommandWith` already supports the `derivationArgs` attribute with the same purpose (which I also think is cleaner). The same interface can be adopted for `writeTextFile` and `writeShellApplication`.
