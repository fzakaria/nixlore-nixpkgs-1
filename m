From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symlinkJoin: ability to strip prefix from tree
Date: Sat, 28 Sep 2024 18:55:51 +0000
Message-ID: <345127.rc1779737425@nixpkgs.nixlore.dev>
In-Reply-To: <345127.patch.c213c2f9fdc4@nixpkgs.nixlore.dev>
References: <345127@nixpkgs.nixlore.dev> <345127.patch.c213c2f9fdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345127#discussion_r1779737425
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -471,23 +475,36 @@ rec {
> [...]
> +        if path == null then null
> +        else if isList path then mapPaths f path
> +        else f path
> +      ) paths;
> +      args = removeAttrs args_ [ "name" "postBuild" "stripPrefix" "paths" "failOnMissing" ]
>          // {
>          inherit preferLocalBuild allowSubstitutes;
> +        paths = mapPaths (path: "${path}${stripPrefix}") paths;

Now that we're adding in something more than just a simple `for` loop, I think this needs a test. 

See the file `pkgs/build-support/trivial-builders/test/default.nix` for the set of tests.

Run the tests using `nix-build -A tests.trivial-builders.symlinkJoin`.

Take a look at `pkgs/test/replace-vars/default.nix` for an example of how to write those tests. `testers.testEqualContents` in particular will be useful, and `testBuildFailure` for demonstrating what happens when the derivation ought to error.

That'll give you the ability to do demonstrate the following cases:

1. Direct, normal use sans any path stripping (maybe with a nested list, per the recursive call).
2. Build failure due to a missing path.
3. Path stripping with missing paths
4. Path stripping with failures due to other reasons that are skipped.
