From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Allow streaming layered containers with non-root Nix store
Date: Mon, 26 Feb 2024 10:43:54 +0000
Message-ID: <282886.rc1502397224@nixpkgs.nixlore.dev>
In-Reply-To: <282886.patch.b2f19980dbe8@nixpkgs.nixlore.dev>
References: <282886@nixpkgs.nixlore.dev> <282886.patch.b2f19980dbe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282886#discussion_r1502397224
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -856,6 +856,11 @@ rec {
>      , # Time of creation of the image. Passing "now" will make the
>        # created date be the time of building.
>        created ? "1970-01-01T00:00:01Z"
> +    , # Credentials for file ownership.

The real documentation is over at `doc/build-helpers/images/dockertools.section.md`.
(I think we should remove these comments and refer to that file instead.)

Which files are affected by this?

Probably the answer also answers:
Does it interact with `fakeRootCommands`?
