From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symlinkJoin: ability to strip prefix from tree
Date: Thu, 13 Feb 2025 20:21:24 +0000
Message-ID: <345127.rc1955163329@nixpkgs.nixlore.dev>
In-Reply-To: <345127.rc1779737425@nixpkgs.nixlore.dev>
References: <345127@nixpkgs.nixlore.dev> <345127.rc1779737425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345127#discussion_r1955163329
X-GitHub-Login: CertainLach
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

> Path stripping with failures due to other reasons that are skipped.

Error skipping behavior was unintentional, it was added to make command not error, i.e `test -d nonexisting && lndir ...` would fail because of `test -d` exit code, and `test -d ... && lndir ... || true` would fix that error code.
Changed to `if test -d ...; then` instead. This way the code is even more ugly, but more correct.

It will skip those paths, whose prefix references some file (This test was added too), but should not ignore other I/O errors.
