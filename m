From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Sun, 22 Sep 2024 09:43:59 +0000
Message-ID: <343595.rc1770359190@nixpkgs.nixlore.dev>
In-Reply-To: <343595.rc1770056028@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev> <343595.rc1770056028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1770359190
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -86,6 +86,10 @@ rec {
>      , preferLocalBuild ? true
>      , derivationArgs ? { }
>      }:
> +    assert lib.assertMsg (destination == "" || lib.hasPrefix "/" destination && destination != "/") ''
> +      destination must start with a /

Agreed ! Perfect!
