From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_7: remove FHS wrapper for Linux, seems to not be needed
Date: Tue, 12 Nov 2024 17:33:24 +0000
Message-ID: <355451.rc1838514391@nixpkgs.nixlore.dev>
In-Reply-To: <355451.patch.33125979f6b9@nixpkgs.nixlore.dev>
References: <355451@nixpkgs.nixlore.dev> <355451.patch.33125979f6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355451#discussion_r1838514391
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -204,8 +197,8 @@ let
>        buildPhase = ''
>          runHook preBuild
>          export HOME=$(mktemp -d)
> -        (cd bazel_src; ${bazelForDeps}/bin/bazel --server_javabase=${runJdk} mod deps --curses=no;
> -        ${bazelForDeps}/bin/bazel --server_javabase=${runJdk} vendor src:bazel_nojdk \
> +        (cd bazel_src; ${bazelForDeps}/bin/bazel --batch --toolchain_resolution_debug --server_javabase=${runJdk} mod deps --curses=no;
> +        ${bazelForDeps}/bin/bazel --batch --toolchain_resolution_debug --server_javabase=${runJdk} vendor src:bazel_nojdk \

```suggestion
        (cd bazel_src; ${bazelForDeps}/bin/bazel --batch --server_javabase=${runJdk} mod deps --curses=no  --toolchain_resolution_debug;
        ${bazelForDeps}/bin/bazel --batch --server_javabase=${runJdk} vendor  --toolchain_resolution_debug src:bazel_nojdk  \
```
