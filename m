From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symlinkJoin: ability to strip prefix from tree
Date: Sat, 28 Sep 2024 18:39:37 +0000
Message-ID: <345127.rc1779732060@nixpkgs.nixlore.dev>
In-Reply-To: <345127.patch.c213c2f9fdc4@nixpkgs.nixlore.dev>
References: <345127@nixpkgs.nixlore.dev> <345127.patch.c213c2f9fdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345127#discussion_r1779732060
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -471,23 +475,36 @@ rec {
> [...]
>      , allowSubstitutes ? false
>      , postBuild ? ""
> +    , failOnMissing ? stripPrefix == ""
>      , ...
>      }:
> +    # Ensure no partial paths used, it will be confusing considering
> +    # most of the time symlinkJoin is used with packages.
> +    assert (stripPrefix == "" || (hasPrefix "/" stripPrefix) && stripPrefix != "/");

Let's use `lib.assertMsg` and turn this comment into a user-facing error message.
