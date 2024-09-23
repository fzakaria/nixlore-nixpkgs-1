From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Mon, 23 Sep 2024 17:56:10 +0000
Message-ID: <343595.rc1771864884@nixpkgs.nixlore.dev>
In-Reply-To: <343595.rc1771614040@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev> <343595.rc1771614040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1771864884
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -86,6 +86,13 @@ rec {
>      , preferLocalBuild ? true
>      , derivationArgs ? { }
>      }:
> +    assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''

Thats a neat trick, thanks for sharing. Besides implicitly treating `destination = "a"` as `destination = "/a"`, like many wrappers (eg. `writeTextDir`) already do, this would be a nice candidate for improving the developer experience of the function.

It would however alter current behavior (as manually passing the current default, using `destination = ""` would fail) which I want to avoid in this change.
