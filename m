From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symlinkJoin: ability to strip prefix from tree
Date: Sat, 28 Sep 2024 18:46:50 +0000
Message-ID: <345127.rc1779733397@nixpkgs.nixlore.dev>
In-Reply-To: <345127.patch.c213c2f9fdc4@nixpkgs.nixlore.dev>
References: <345127@nixpkgs.nixlore.dev> <345127.patch.c213c2f9fdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345127#discussion_r1779733397
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -471,23 +475,36 @@ rec {
>    symlinkJoin =
>      args_@{ name
>      , paths
> +    , stripPrefix ? ""
>      , preferLocalBuild ? true
>      , allowSubstitutes ? false
>      , postBuild ? ""
> +    , failOnMissing ? stripPrefix == ""

Please add documentation for this above.
